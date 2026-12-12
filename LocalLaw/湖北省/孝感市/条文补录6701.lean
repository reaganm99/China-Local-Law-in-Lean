import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文节选
第三十三条（节选）　原物业服务企业退出物业管理项目后，业主大会仍未选聘到新的物业服务企业的，由全体业主共同承担管理义务，街道办事处、乡镇人民政府和社区居民委员会应当采取相应措施维护住宅小区公共秩序。
同一记录办理事项核对
-/
def check_da7643d3e17b_33 : Rule :=
  ⟨"原物业服务企业退出物业管理项目后，业主大会仍未选聘到新的物业服务企业的，由全体业主共同承担管理义务，街道办事处、乡镇人民政府和社区居民委员会应当", false, .actTake, "相应措施维护住宅小区公共秩序"⟩
theorem rule_da7643d3e17b_33 (e : Evidence) :
    review check_da7643d3e17b_33 e = .matched ↔ backed check_da7643d3e17b_33 e :=
  matched_iff check_da7643d3e17b_33 e
example : tests check_da7643d3e17b_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《孝感市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6
原文节选
第四条（节选）　停车场的建设和管理工作，应当遵循政府主导、市场调节，
同一记录办理事项核对
-/
def check_eda5b6702c72_4 : Rule :=
  ⟨"停车场的建设和管理工作，应当", false, .actFollow, "政府主导、市场调节"⟩
theorem rule_eda5b6702c72_4 (e : Evidence) :
    review check_eda5b6702c72_4 e = .matched ↔ backed check_eda5b6702c72_4 e :=
  matched_iff check_eda5b6702c72_4 e
example : tests check_eda5b6702c72_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文节选
第二十六条（节选）　对途经饮用水水源保护区、自然保护地等生态敏感区域的农村公路，县（市、区）人民政府应当落实生态敏感区域管控要求，
同一记录办理事项核对
-/
def check_755d4a1cd18f_26 : Rule :=
  ⟨"对途经饮用水水源保护区、自然保护地等生态敏感区域的农村公路，县（市、区）人民政府应当", false, .actImplement, "生态敏感区域管控要求"⟩
theorem rule_755d4a1cd18f_26 (e : Evidence) :
    review check_755d4a1cd18f_26 e = .matched ↔ backed check_755d4a1cd18f_26 e :=
  matched_iff check_755d4a1cd18f_26 e
example : tests check_755d4a1cd18f_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第四条（节选）　城市综合管理应当遵循政府主导、公众参与，
同一记录办理事项核对
-/
def check_43dd72750018_4 : Rule :=
  ⟨"城市综合管理应当", false, .actFollow, "政府主导、公众参与"⟩
theorem rule_43dd72750018_4 (e : Evidence) :
    review check_43dd72750018_4 e = .matched ↔ backed check_43dd72750018_4 e :=
  matched_iff check_43dd72750018_4 e
example : tests check_43dd72750018_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第二十一条（节选）　责任区管理应当明确责任区域、责任单位、责任人，
同一记录办理事项核对
-/
def check_43dd72750018_21 : Rule :=
  ⟨"责任区管理应当", false, .actSpecify, "责任区域、责任单位、责任人"⟩
theorem rule_43dd72750018_21 (e : Evidence) :
    review check_43dd72750018_21 e = .matched ↔ backed check_43dd72750018_21 e :=
  matched_iff check_43dd72750018_21 e
example : tests check_43dd72750018_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《孝感市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb19320145069
原文节选
第三条（节选）　海绵城市建设管理应当遵循生态为本、自然循环，
同一记录办理事项核对
-/
def check_f565945dc484_3 : Rule :=
  ⟨"海绵城市建设管理应当", false, .actFollow, "生态为本、自然循环"⟩
theorem rule_f565945dc484_3 (e : Evidence) :
    review check_f565945dc484_3 e = .matched ↔ backed check_f565945dc484_3 e :=
  matched_iff check_f565945dc484_3 e
example : tests check_f565945dc484_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
