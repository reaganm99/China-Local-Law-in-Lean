import Std

/-
《嘉兴市居家养老服务条例》第11条第一款首句中的面积标准（2023年12月28日市人大常委会通过，2024年3月29日省人大常委会批准）
https://www.jxrenda.gov.cn/dflf/fgqw/202503/t20250306_3112086.shtml
建模范围　新建住宅小区的居家养老服务用房，套内建筑面积须同时达到项目总建筑面积的千分之二和每百户 20 平方米。
只考虑户数是 100 的整数倍且面积用整平方米精确表示的单个新建小区，hundreds 是百户数。
用交叉相乘比较，避免整除舍入。不判断跨小区统筹、同步建设和其他配置要求。
-/

namespace LocalLaw.«嘉兴市».«养老用房»

/- 原文 · 第十一条（全条）
第十一条　新建住宅小区的居家养老服务用房应当按照套内建筑面积不少于该项目总建筑面积的千分之二，且每百户不少于二十平方米的标准集中配套建设，并与住宅小区同步规划、同步建设、同步验收、同步交付。自然资源和规划部门应当在规划条件或者相关文件中明确居家养老服务用房的建设要求、建筑面积等内容。
已建成住宅小区的居家养老服务用房应当按照套内建筑面积不少于该项目总建筑面积的千分之二，且每百户不少于二十平方米的标准集中配置；未达到配置标准的，县（市、区）人民政府应当通过补建、购置、置换、租赁等方式，在本条例施行后三年内配置到位。
鼓励以社区为单元统筹若干个住宅小区的配套建设指标，就近就便集中配置居家养老服务用房，每处不少于二百平方米。
鼓励农村集体经济组织依法使用集体土地为本组织成员建设非营利性居家养老服务用房。
-/
def meetsArea (total hundreds inside : Nat) : Prop :=
  total * 2 ≤ inside * 1000 ∧ hundreds * 20 ≤ inside

theorem stricterThreshold (total hundreds inside : Nat) :
    meetsArea total hundreds inside ↔
    if hundreds * 10000 ≤ total then total * 2 ≤ inside * 1000
    else hundreds * 20 ≤ inside := by
  unfold meetsArea
  split <;> omega

example : meetsArea 30000 3 60 := by unfold meetsArea; omega
example : ¬ meetsArea 30001 3 60 := by unfold meetsArea; omega
example : ¬ meetsArea 20000 3 40 := by unfold meetsArea; omega

end LocalLaw.«嘉兴市».«养老用房»
