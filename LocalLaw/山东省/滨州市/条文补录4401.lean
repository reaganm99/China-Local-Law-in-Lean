import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第二十六条（节选）　市、县（市）人民政府自然资源规划部门应当会同城乡水务、城市管理等部门将水体管理保护范围外一定区域划为建设控制地带，明确建筑退线距离以及其他建设控制要求，严格控制建筑高度、体量、风格、色彩等。
会同办理义务核对
-/
def check_6b1adc7dcc75_26 : Rule := ⟨"", "市、县（市）人民政府自然资源规划部门", .duty, .joint, "城乡水务、城市管理等部门", "将水体管理保护范围外一定区域划为建设控制地带，明确建筑退线距离以及其他建设控制要求，严格控制建筑高度、体量、风格、色彩等"⟩
theorem rule_6b1adc7dcc75_26 (e : Evidence) :
    review check_6b1adc7dcc75_26 e = outcome .duty (e check_6b1adc7dcc75_26).performed ∧
      outcome .duty (e check_6b1adc7dcc75_26).performed ≠ .pending ↔
    corresponds check_6b1adc7dcc75_26 e ∧ outcome .duty (e check_6b1adc7dcc75_26).performed ≠ .pending :=
  review_iff check_6b1adc7dcc75_26 e
example : tests check_6b1adc7dcc75_26 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《滨州市渤海老区革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d36cf706c
原文节选
第九条（节选）　对于新发现的革命遗址遗迹或者需要升级保护的革命遗址遗迹保护单位，文物行政部门应当会同民政部门及时研究，按程序报批、公布。
会同办理义务核对
-/
def check_c429629f25af_9 : Rule := ⟨"对于新发现的革命遗址遗迹或者需要升级保护的革命遗址遗迹保护单位，", "文物行政部门", .duty, .joint, "民政部门", "及时研究，按程序报批、公布"⟩
theorem rule_c429629f25af_9 (e : Evidence) :
    review check_c429629f25af_9 e = outcome .duty (e check_c429629f25af_9).performed ∧
      outcome .duty (e check_c429629f25af_9).performed ≠ .pending ↔
    corresponds check_c429629f25af_9 e ∧ outcome .duty (e check_c429629f25af_9).performed ≠ .pending :=
  review_iff check_c429629f25af_9 e
example : tests check_c429629f25af_9 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《滨州市渤海老区革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d36cf706c
原文节选
第二十一条（节选）　革命遗址遗迹保护利用所涉及的抢险加固、保养维护、修缮、环境整治、展陈设计施工等工程项目和专项补助资金的申报、审批、管理的具体程序和要求，由市文物行政部门会同民政、财政、党史研究机构制定具体办法。
会同分工核对
-/
def check_c429629f25af_21 : Rule := ⟨"革命遗址遗迹保护利用所涉及的抢险加固、保养维护、修缮、环境整治、展陈设计施工等工程项目和专项补助资金的申报、审批、管理的具体程序和要求，", "市文物行政部门", .assignment, .joint, "民政、财政、党史研究机构", "制定具体办法"⟩
theorem rule_c429629f25af_21 (e : Evidence) :
    review check_c429629f25af_21 e = outcome .assignment (e check_c429629f25af_21).performed ∧
      outcome .assignment (e check_c429629f25af_21).performed ≠ .pending ↔
    corresponds check_c429629f25af_21 e ∧ outcome .assignment (e check_c429629f25af_21).performed ≠ .pending :=
  review_iff check_c429629f25af_21 e
example : tests check_c429629f25af_21 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
