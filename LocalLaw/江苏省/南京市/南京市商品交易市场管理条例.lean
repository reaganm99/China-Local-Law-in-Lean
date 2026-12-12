import Std

/- 《南京市商品交易市场管理条例》
南京市人民代表大会常务委员会 · 索引公布日 2020-12-11，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
-/

namespace LocalLaw.«江苏省».«南京市».«南京市商品交易市场管理条例»

/- 原文
第九条　新建、改建、扩建市场，将非市场改为市场或者市场改为其他用途、业态市场的，应当符合城市商业网点规划和市场基础设施建设标准的规定。
-/

/- 规定所列的市场新建、改扩建及改用情形。同时核对商业网点规划与市场基础设施建设标准。 -/
def marketProjectPasses (commercialPlan infrastructureStandard : Bool) : Bool :=
  commercialPlan && infrastructureStandard

theorem marketProject_passes_iff (commercialPlan infrastructureStandard : Bool) :
    marketProjectPasses commercialPlan infrastructureStandard = true ↔
      commercialPlan = true ∧ infrastructureStandard = true := by
  cases commercialPlan <;> cases infrastructureStandard <;> decide

example : marketProjectPasses true true = true := rfl
example : marketProjectPasses true false = false := rfl

/- 原文
第四十一条　市场监管、农业农村、卫生健康等行政主管部门应当在市场内公布投诉举报电话和联系方式，接到举报、投诉后应当做好记录，及时调查处理，并按照规定答复举报、投诉人。
-/

/- 主管部门接到市场内举报或投诉后的处理。处理流程应包括记录、及时调查处理及按规定答复。 -/
def complaintHandlingPasses (recorded timelyInvestigation prescribedReply : Bool) : Bool :=
  recorded && timelyInvestigation && prescribedReply

theorem complaintHandling_requires_reply (recorded timelyInvestigation prescribedReply : Bool)
    (passed : complaintHandlingPasses recorded timelyInvestigation prescribedReply = true) :
    prescribedReply = true := by
  cases prescribedReply <;> simp [complaintHandlingPasses] at passed ⊢

example : complaintHandlingPasses true true true = true := rfl
example : complaintHandlingPasses true true false = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市商品交易市场管理条例»
