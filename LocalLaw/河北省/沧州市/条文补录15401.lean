import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第五十一条（节选）　地方性法规的解释要求应当以书面形式提出，并载明下列事项：（一）法规名称及需要解释的具体条款；（二）主要争议内容及理由；（三）提议人名称、提议日期；（四）其他相关情况。
连续编号分项核对·逐项要求的履行记录
-/
def check_97292c2c5e99_51 : Rule :=
  ⟨"地方性法规的解释要求应当以书面形式提出，并载明下列事项：", .duty, ["法规名称及需要解释的具体条款", "主要争议内容及理由", "提议人名称、提议日期", "其他相关情况"]⟩
theorem rule_97292c2c5e99_51 (e : Evidence) :
    confirmed check_97292c2c5e99_51 e = true ↔ e.sameCase = true ∧ e.common check_97292c2c5e99_51.head = .yes ∧
      (∃ s ∈ check_97292c2c5e99_51.items, matched check_97292c2c5e99_51 e s = true) ∧
      (requiresAll check_97292c2c5e99_51.mode = true → ∀ s ∈ check_97292c2c5e99_51.items, accounted check_97292c2c5e99_51 e s = true) :=
  confirmed_iff check_97292c2c5e99_51 e
set_option maxRecDepth 4096 in
example : tests check_97292c2c5e99_51 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文节选
第二十六条（节选）　排水设施维护维修单位按照下列规定确定：（一）公共排水设施的维护维修，由排水行政主管部门依法确定维护维修单位；建设单位未依法办理移交手续的，由建设单位负责；建设单位被撤销、注销的，由原建设单位的主管部门确定维护维修单位；（二）自行建设的排水设施及其至公共排水设施连接点范围内的设施的维护维修，由产权单位或者个人负责；（三）住宅小区内部以及至公共排水设施连接点范围内的排水设施的维护维修由开发建设单位、业主或者受委托的物业服务企业负责，排水行政主管部门会同房地产行政主管部门、街道办事处、镇（乡）人民政府等有关部门依据职责负责协调监管；（四）产权不明、跨区域或者难以确定责任主体的排水设施的维护维修，由排水行政主管部门会同所在地街道办事处或者镇（乡）人民政府确定维护维修单位。
连续编号分项核对·列举事项的分项归属
-/
def check_f9432a4443f3_26 : Rule :=
  ⟨"排水设施维护维修单位按照下列规定确定：", .candidate, ["公共排水设施的维护维修，由排水行政主管部门依法确定维护维修单位；建设单位未依法办理移交手续的，由建设单位负责；建设单位被撤销、注销的，由原建设单位的主管部门确定维护维修单位", "自行建设的排水设施及其至公共排水设施连接点范围内的设施的维护维修，由产权单位或者个人负责", "住宅小区内部以及至公共排水设施连接点范围内的排水设施的维护维修由开发建设单位、业主或者受委托的物业服务企业负责，排水行政主管部门会同房地产行政主管部门、街道办事处、镇（乡）人民政府等有关部门依据职责负责协调监管", "产权不明、跨区域或者难以确定责任主体的排水设施的维护维修，由排水行政主管部门会同所在地街道办事处或者镇（乡）人民政府确定维护维修单位"]⟩
theorem rule_f9432a4443f3_26 (e : Evidence) :
    confirmed check_f9432a4443f3_26 e = true ↔ e.sameCase = true ∧ e.common check_f9432a4443f3_26.head = .yes ∧
      (∃ s ∈ check_f9432a4443f3_26.items, matched check_f9432a4443f3_26 e s = true) ∧
      (requiresAll check_f9432a4443f3_26.mode = true → ∀ s ∈ check_f9432a4443f3_26.items, accounted check_f9432a4443f3_26 e s = true) :=
  confirmed_iff check_f9432a4443f3_26 e
set_option maxRecDepth 4096 in
example : tests check_f9432a4443f3_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《沧州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
原文节选
第十九条（节选）　住宅小区电梯保修期满后，出现故障、运行异常或者存在事故隐患，需要重大修理、改造、更新的，所需资金按照以下方式筹集：（一）已经建立住宅专项维修资金的，经业主共同决定，按照规定程序从住宅专项维修资金中列支；（二）未建立住宅专项维修资金或者住宅专项维修资金不足的，业主对费用承担有约定的，按照约定执行；没有约定或者约定不明确的，按照业主专有部分面积所占比例确定。
连续编号分项核对·列举事项的分项归属
-/
def check_729e86370a9c_19 : Rule :=
  ⟨"住宅小区电梯保修期满后，出现故障、运行异常或者存在事故隐患，需要重大修理、改造、更新的，所需资金按照以下方式筹集：", .candidate, ["已经建立住宅专项维修资金的，经业主共同决定，按照规定程序从住宅专项维修资金中列支", "未建立住宅专项维修资金或者住宅专项维修资金不足的，业主对费用承担有约定的，按照约定执行；没有约定或者约定不明确的，按照业主专有部分面积所占比例确定"]⟩
theorem rule_729e86370a9c_19 (e : Evidence) :
    confirmed check_729e86370a9c_19 e = true ↔ e.sameCase = true ∧ e.common check_729e86370a9c_19.head = .yes ∧
      (∃ s ∈ check_729e86370a9c_19.items, matched check_729e86370a9c_19 e s = true) ∧
      (requiresAll check_729e86370a9c_19.mode = true → ∀ s ∈ check_729e86370a9c_19.items, accounted check_729e86370a9c_19 e s = true) :=
  confirmed_iff check_729e86370a9c_19 e
set_option maxRecDepth 4096 in
example : tests check_729e86370a9c_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
