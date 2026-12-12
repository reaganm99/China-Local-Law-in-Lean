import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文节选
第六条（节选）　省人民政府和雁门关农牧交错带内设区的市、县（市、区）人民政府发展和改革、科学技术、财政、自然资源、生态环境、交通运输、水行政、农业农村、应急管理，以及林业和草原、畜牧兽医、农机等部门应当按照各自职责，做好统筹、协调、指导和服务等工作，
明示办理依据核对
-/
def check_a060a236c9e1_6 : Rule :=
  ⟨"省人民政府和雁门关农牧交错带内设区的市、县（市、区）人民政府发展和改革、科学技术、财政、自然资源、生态环境、交通运输、水行政、农业农村、应急管理，以及林业和草原、畜牧兽医、农机等部门应当", false, "按照各自职责", "做好统筹、协调、指导和服务等工作", .division, false⟩
theorem rule_a060a236c9e1_6 (e : Evidence) :
    review check_a060a236c9e1_6 e = .met ↔ observed check_a060a236c9e1_6 e :=
  met_iff check_a060a236c9e1_6 e
example : tests check_a060a236c9e1_6 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
原文节选
第十九条（节选）　村民委员会撤销或者范围调整的，应当按照规定的程序先行对村集体资产清产核资、明晰产权，
明示办理依据核对
-/
def check_496b186005d9_19 : Rule :=
  ⟨"村民委员会撤销或者范围调整的，应当", false, "按照规定的程序", "先行对村集体资产清产核资、明晰产权", .process, false⟩
theorem rule_496b186005d9_19 (e : Evidence) :
    review check_496b186005d9_19 e = .met ↔ observed check_496b186005d9_19 e :=
  met_iff check_496b186005d9_19 e
example : tests check_496b186005d9_19 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《山西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6f9470b0
原文节选
第二十二条（节选）　科技计划（专项、基金等）项目不能达到预期目的，原始记录能够证明承担项目的科研人员履行了勤勉尽责义务，经专家评议，项目主管部门应当按照相关程序予以结题。
明示办理依据核对
-/
def check_e0be0ffad8fe_22 : Rule :=
  ⟨"科技计划（专项、基金等）项目不能达到预期目的，原始记录能够证明承担项目的科研人员履行了勤勉尽责义务，经专家评议，项目主管部门应当", false, "按照相关程序", "予以结题", .process, false⟩
theorem rule_e0be0ffad8fe_22 (e : Evidence) :
    review check_e0be0ffad8fe_22 e = .met ↔ observed check_e0be0ffad8fe_22 e :=
  met_iff check_e0be0ffad8fe_22 e
example : tests check_e0be0ffad8fe_22 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文节选
第三十条（节选）　绿色建筑所有权人、使用权人或者其委托的物业服务人，应当按照有关规定将建筑能耗数据报所在地设区的市或者县(市)人民政府住房和城乡建设主管部门。
明示办理依据核对
-/
def check_604cbc00275b_30 : Rule :=
  ⟨"绿色建筑所有权人、使用权人或者其委托的物业服务人，应当", false, "按照有关规定", "将建筑能耗数据报所在地设区的市或者县(市)人民政府住房和城乡建设主管部门", .rules, false⟩
theorem rule_604cbc00275b_30 (e : Evidence) :
    review check_604cbc00275b_30 e = .met ↔ observed check_604cbc00275b_30 e :=
  met_iff check_604cbc00275b_30 e
example : tests check_604cbc00275b_30 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
