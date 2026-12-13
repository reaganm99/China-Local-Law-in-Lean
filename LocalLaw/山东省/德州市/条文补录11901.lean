import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文节选
第四条（节选）　县（市、区）人民政府根据养犬管理实际，可以将重点管理区内的农村地区调整为一般管理区，将一般管理区内的乡镇人民政府所在地和人口密集区域调整为重点管理区，并向社会公布。
选项中的两项关联记录
-/
def check_8d0b85326c95_4 : Rule :=
  ⟨"县（市、区）人民政府根据养犬管理实际，可以将重点管理区内的农村地区调整为一般管理区，将一般管理区内的乡镇人民政府所在地和人口密集区域调整为重点管理区，并向社会公布。", .option, "将重点管理区内的农村地区调整为一般管理区，将一般管理区内的乡镇人民政府所在地和人口密集区域调整为重点管理区", "向社会公布"⟩
theorem rule_8d0b85326c95_4 (e : Evidence)
    (hs : e.scope check_8d0b85326c95_4.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_8d0b85326c95_4 e = .optionTaken ↔
      e.recorded check_8d0b85326c95_4.first = .yes ∧ e.recorded check_8d0b85326c95_4.second = .yes :=
  complete_iff check_8d0b85326c95_4 e hs hm
example : tests check_8d0b85326c95_4 =
    [.optionTaken, .partialOption, .partialOption, .notTaken, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
