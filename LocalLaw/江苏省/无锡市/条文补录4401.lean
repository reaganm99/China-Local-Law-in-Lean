import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第四十八条（节选）　交通运输行政主管部门应当会同财政、价格、审计、国有资产管理等部门，建立公共交通综合考核和评价制度，并进行年度考核和评价。
会同办理义务核对
-/
def check_2d1b19d5a5cd_48 : Rule := ⟨"", "交通运输行政主管部门", .duty, .joint, "财政、价格、审计、国有资产管理等部门", "建立公共交通综合考核和评价制度，并进行年度考核和评价"⟩
theorem rule_2d1b19d5a5cd_48 (e : Evidence) :
    review check_2d1b19d5a5cd_48 e = outcome .duty (e check_2d1b19d5a5cd_48).performed ∧
      outcome .duty (e check_2d1b19d5a5cd_48).performed ≠ .pending ↔
    corresponds check_2d1b19d5a5cd_48 e ∧ outcome .duty (e check_2d1b19d5a5cd_48).performed ≠ .pending :=
  review_iff check_2d1b19d5a5cd_48 e
example : tests check_2d1b19d5a5cd_48 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第十九条（节选）　对不符合有关规定的排污口，生态环境部门应当会同水利、排水、城市管理等部门依法予以处理；
会同办理义务核对
-/
def check_163d6b0a7b41_19 : Rule := ⟨"对不符合有关规定的排污口，", "生态环境部门", .duty, .joint, "水利、排水、城市管理等部门", "依法予以处理"⟩
theorem rule_163d6b0a7b41_19 (e : Evidence) :
    review check_163d6b0a7b41_19 e = outcome .duty (e check_163d6b0a7b41_19).performed ∧
      outcome .duty (e check_163d6b0a7b41_19).performed ≠ .pending ↔
    corresponds check_163d6b0a7b41_19 e ∧ outcome .duty (e check_163d6b0a7b41_19).performed ≠ .pending :=
  review_iff check_163d6b0a7b41_19 e
example : tests check_163d6b0a7b41_19 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第五十九条（节选）　对未依法依规履行水生态环境保护职责或者履行职责不到位的地方人民政府及其相关部门负责人，或者未落实水生态环境保护主体责任的相关企业负责人，市生态环境部门应当会同有关部门采取挂牌督办等措施，予以督促。
会同办理义务核对
-/
def check_163d6b0a7b41_59 : Rule := ⟨"对未依法依规履行水生态环境保护职责或者履行职责不到位的地方人民政府及其相关部门负责人，或者未落实水生态环境保护主体责任的相关企业负责人，", "市生态环境部门", .duty, .joint, "有关部门", "采取挂牌督办等措施，予以督促"⟩
theorem rule_163d6b0a7b41_59 (e : Evidence) :
    review check_163d6b0a7b41_59 e = outcome .duty (e check_163d6b0a7b41_59).performed ∧
      outcome .duty (e check_163d6b0a7b41_59).performed ≠ .pending ↔
    corresponds check_163d6b0a7b41_59 e ∧ outcome .duty (e check_163d6b0a7b41_59).performed ≠ .pending :=
  review_iff check_163d6b0a7b41_59 e
example : tests check_163d6b0a7b41_59 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
