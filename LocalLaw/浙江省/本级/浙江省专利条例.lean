import Std

/- 《浙江省专利条例》
浙江省人民代表大会常务委员会 · 索引公布日 2015-09-25
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
-/

namespace LocalLaw.«浙江省».«本级».«浙江省专利条例»

/- 原文
第二十二条　省、设区的市专利行政部门负责调解专利纠纷，处理专利侵权纠纷，依职权查处假冒专利、重复侵权、有重大影响的专利侵权案件。
有条件的县（市、区）专利行政部门，经设区的市人民政府决定，可以行使前款规定的职权。
本条第一款规定的有重大影响的专利侵权案件的范围，由省专利行政部门规定。
-/

/- 第二款县级专利行政部门职权。对具备条件的县级专利行政部门，须经设区的市人民政府决定，才可行使第一款所列职权。 -/
def countyPatentPowers (qualified cityDecision : Bool) : Bool :=
  qualified && cityDecision

theorem county_powers_when_qualified_and_approved
    (qualified cityDecision : Bool) (hq : qualified = true)
    (hd : cityDecision = true) :
    countyPatentPowers qualified cityDecision = true := by
  simp [countyPatentPowers, hq, hd]

example : countyPatentPowers true true = true := by decide
example : countyPatentPowers true false = false := by decide
example : countyPatentPowers false true = false := by decide

/- 原文
第三十七条　从事专利代理、信息咨询、检索、评估、运营等中介服务机构，依法取得设立登记后，方可从事专利服务。法律、行政法规规定应当具备相应资格、资质的，应当依法取得相应资格、资质。
专利代理、信息咨询、检索、评估、运营等中介服务机构及其工作人员，应当依法开展中介服务，加强自律，不得出具虚假报告和以不正当手段招揽业务，不得与当事人串通牟取不正当利益，不得损害国家利益和公共利益，不得损害专利申请人、专利权人、利害关系人的合法权益。
-/

/- 第一款专利中介服务机构登记与资质。须依法取得设立登记。另有法律或行政法规要求资格或资质的，还须依法取得相应资格或资质。 -/
def patentServiceEntryConditions (registered qualificationsRequired qualificationsObtained : Bool) : Bool :=
  registered && (!qualificationsRequired || qualificationsObtained)

theorem registered_without_additional_requirements (obtained : Bool) :
    patentServiceEntryConditions true false obtained = true := by
  simp [patentServiceEntryConditions]

example : patentServiceEntryConditions true true true = true := by decide
example : patentServiceEntryConditions true true false = false := by decide
example : patentServiceEntryConditions false false true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省专利条例»
