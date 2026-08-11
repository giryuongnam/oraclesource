-- orders 테이블의 모든 컬럼 조회
SELECT *
FROM ORDERS o 


-- 주문번호와(order_id) 주문일시만(order_tms) 조회
SELECT O.ORDER_ID , O.ORDER_TMS 
FROM ORDERS o 


-- 주문상태가 OPEN 인 주문만 조회
--SELECT O.ORDER_STATUS = 'OPEN'
--FROM ORDERS o 

-- 주문상태가 CANCELLED OR REFUNDED 인 주문 조회
SELECT o.ORDER_STATUS
FROM ORDERS o
WHERE o.ORDER_STATUS IN ('CANCELLED','REFUNDED'); 

-- STORE_ID 가 1인 주문 중에서 주문 상태가 COMPLETE 가 아닌 주문조회
SELECT *
FROM ORDERS o 
WHERE O.ORDER_STATUS  != 'COMPLETE';

-- 2022년 1월1일 이후 주문된 건만 조회
SELECT *
FROM ORDERS o 
WHERE O.ORDER_TMS >= '2022-01-01';

-- 전체 주문을 최신 주문일시 순으로 정렬하여 조회

SELECT *
FROM ORDERS o 
ORDER BY O.ORDER_TMS DESC;