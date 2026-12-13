import Std

/- 《宿州市符离集烧鸡保护与发展条例》
宿州市人民代表大会常务委员会 · 索引公布日 2026-01-09，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c45430fb07c32
-/

namespace LocalLaw.«安徽省».«宿州市».«宿州市符离集烧鸡保护与发展条例»

/- 原文
第七条　符离集烧鸡生产经营主体应当使用经检验检疫合格、来源可追溯的淮北麻鸡或者其他优质鸡种为原料鸡。
市、埇桥区人民政府及其有关部门应当科学布局、引导和支持原料鸡养殖基地建设，推动原料鸡养殖的本地化、标准化、规模化、品牌化。
鼓励和支持符离集烧鸡生产经营主体采取订单农业等方式，按照统一供种、统一供料、统一管理、统一品牌的模式组织养殖原料鸡。
-/

/- 养殖基地建设的行政职责。取第二款中市、埇桥区人民政府及有关部门对养殖基地建设的科学布局、引导和支持职责。 -/
def dutiesIncludeBaseSupportCheck (planned guided supported : Bool) : Bool :=
  planned && guided && supported

theorem dutiesIncludeBaseSupport (planned guided supported : Bool) :
    dutiesIncludeBaseSupportCheck planned guided supported = true → supported = true := by
  intro h
  simp only [dutiesIncludeBaseSupportCheck, Bool.and_eq_true] at h
  exact h.2

example : dutiesIncludeBaseSupportCheck true true true = true := by decide

example : dutiesIncludeBaseSupportCheck true true false = false := by decide

/- 原文
第十条　鼓励和支持符离集烧鸡生产经营主体将传统经营方式与现代服务手段相结合，巩固发展连锁经营、直营、加盟等营销模式，加快发展电子商务，促进“线上线下”融合发展。
-/

/- 经营方式扶持。建模条例明确鼓励和支持的传统经营方式与现代服务手段相结合这一做法。 -/
def encouragedServiceIntegration (traditional modern : Bool) : Bool :=
  traditional && modern

theorem combinedServicesEncouraged (traditional modern : Bool)
    (hTraditional : traditional = true) (hModern : modern = true) :
    encouragedServiceIntegration traditional modern = true := by
  simp [encouragedServiceIntegration, hTraditional, hModern]

example : encouragedServiceIntegration true true = true := by decide

example : encouragedServiceIntegration true false = false := by decide

end LocalLaw.«安徽省».«宿州市».«宿州市符离集烧鸡保护与发展条例»
