import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《湖北省人民代表大会代表约见国家机关负责人办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f995293a50
原文节选
第十条（节选）　提出约见的代表对处理情况不满意的，由组织约见活动的人大常委会代表工作机构交有关国家机关重新办理，并跟踪督办。
明示前提的承办核对
-/
def check_72a3a43f4e28_10 : Rule :=
  ⟨"提出约见的代表对处理情况不满意的", .ifCase, "组织约见活动的人大常委会代表工作机构交有关国家机关重新办理，并跟踪督办"⟩
theorem rule_72a3a43f4e28_10 (e : Evidence) :
    review check_72a3a43f4e28_10 e = .recorded ↔ e.scope check_72a3a43f4e28_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_72a3a43f4e28_10 e = .yes ∧ e.office check_72a3a43f4e28_10.handling = .yes ∧
      e.action check_72a3a43f4e28_10.handling = .yes :=
  recorded_iff check_72a3a43f4e28_10 e
example : tests check_72a3a43f4e28_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第二十九条（节选）　国有独资企业、国有独资公司有本条例第二十七条第一款第（一）项至第（四）项规定的重大事项，由履行出资人职责的机构决定。
明列事项的承办核对
-/
def check_1607f82761db_29 : Rule :=
  ⟨"国有独资企业、国有独资公司有本条例第二十七条第一款第（一）项至第（四）项规定的重大事项", .matter, "履行出资人职责的机构决定"⟩
theorem rule_1607f82761db_29 (e : Evidence) :
    review check_1607f82761db_29 e = .recorded ↔ e.scope check_1607f82761db_29.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_1607f82761db_29 e = .yes ∧ e.office check_1607f82761db_29.handling = .yes ∧
      e.action check_1607f82761db_29.handling = .yes :=
  recorded_iff check_1607f82761db_29 e
example : tests check_1607f82761db_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第三十七条（节选）　投票站、选举大会或者流动票箱的选举，由选举委员会或者选举委员会委托选举工作组主持，并向选民宣布选举注意事项。
明列事项的承办核对
-/
def check_1baae04b3e56_37 : Rule :=
  ⟨"投票站、选举大会或者流动票箱的选举", .matter, "选举委员会或者选举委员会委托选举工作组主持，并向选民宣布选举注意事项"⟩
theorem rule_1baae04b3e56_37 (e : Evidence) :
    review check_1baae04b3e56_37 e = .recorded ↔ e.scope check_1baae04b3e56_37.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_1baae04b3e56_37 e = .yes ∧ e.office check_1baae04b3e56_37.handling = .yes ∧
      e.action check_1baae04b3e56_37.handling = .yes :=
  recorded_iff check_1baae04b3e56_37 e
example : tests check_1baae04b3e56_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省各级人民代表大会代表补选办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286395e5229c
原文节选
第三条（节选）　补选代表，由原选区或选举单位进行。
明列事项的承办核对
-/
def check_c3099b1ff433_3 : Rule :=
  ⟨"补选代表", .matter, "原选区或选举单位进行"⟩
theorem rule_c3099b1ff433_3 (e : Evidence) :
    review check_c3099b1ff433_3 e = .recorded ↔ e.scope check_c3099b1ff433_3.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c3099b1ff433_3 e = .yes ∧ e.office check_c3099b1ff433_3.handling = .yes ∧
      e.action check_c3099b1ff433_3.handling = .yes :=
  recorded_iff check_c3099b1ff433_3 e
example : tests check_c3099b1ff433_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第七条（节选）　人大常委会主任因故不能工作或者缺位的时候，根据主任会议提名，由本级人大常委会在副主任中推选一名代理主任。
明列事项的承办核对
-/
def check_6d0701d9bc1f_7 : Rule :=
  ⟨"人大常委会主任因故不能工作或者缺位的时候，根据主任会议提名", .matter, "本级人大常委会在副主任中推选一名代理主任"⟩
theorem rule_6d0701d9bc1f_7 (e : Evidence) :
    review check_6d0701d9bc1f_7 e = .recorded ↔ e.scope check_6d0701d9bc1f_7.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6d0701d9bc1f_7 e = .yes ∧ e.office check_6d0701d9bc1f_7.handling = .yes ∧
      e.action check_6d0701d9bc1f_7.handling = .yes :=
  recorded_iff check_6d0701d9bc1f_7 e
example : tests check_6d0701d9bc1f_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第四十七条（节选）　按规定程序报请批准新设立或者改变名称的人民政府部门的厅长、局长、委员会主任，由本级人大常委会按本条例有关规定决定任命。
明列事项的承办核对
-/
def check_6d0701d9bc1f_47 : Rule :=
  ⟨"按规定程序报请批准新设立或者改变名称的人民政府部门的厅长、局长、委员会主任", .matter, "本级人大常委会按本条例有关规定决定任命"⟩
theorem rule_6d0701d9bc1f_47 (e : Evidence) :
    review check_6d0701d9bc1f_47 e = .recorded ↔ e.scope check_6d0701d9bc1f_47.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6d0701d9bc1f_47 e = .yes ∧ e.office check_6d0701d9bc1f_47.handling = .yes ∧
      e.action check_6d0701d9bc1f_47.handling = .yes :=
  recorded_iff check_6d0701d9bc1f_47 e
example : tests check_6d0701d9bc1f_47 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第三十六条（节选）　划拨土地使用权实行有偿使用的收益，由市、县土地行政主管部门按有偿使用合同的约定收取，按国家和省有关规定用于城市基础设施建设和耕地开发。
明列事项的承办核对
-/
def check_4631bcea6ac5_36 : Rule :=
  ⟨"划拨土地使用权实行有偿使用的收益", .matter, "市、县土地行政主管部门按有偿使用合同的约定收取，按国家和省有关规定用于城市基础设施建设和耕地开发"⟩
theorem rule_4631bcea6ac5_36 (e : Evidence) :
    review check_4631bcea6ac5_36 e = .recorded ↔ e.scope check_4631bcea6ac5_36.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_4631bcea6ac5_36 e = .yes ∧ e.office check_4631bcea6ac5_36.handling = .yes ∧
      e.action check_4631bcea6ac5_36.handling = .yes :=
  recorded_iff check_4631bcea6ac5_36 e
example : tests check_4631bcea6ac5_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第六十三条（节选）　代表因法定情形而终止代表资格、被暂时停止执行代表职务的，由代表资格审查委员会向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会报告。
明示前提的承办核对
-/
def check_8ce4bcdbcd26_63 : Rule :=
  ⟨"代表因法定情形而终止代表资格、被暂时停止执行代表职务的", .ifCase, "代表资格审查委员会向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会报告"⟩
theorem rule_8ce4bcdbcd26_63 (e : Evidence) :
    review check_8ce4bcdbcd26_63 e = .recorded ↔ e.scope check_8ce4bcdbcd26_63.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8ce4bcdbcd26_63 e = .yes ∧ e.office check_8ce4bcdbcd26_63.handling = .yes ∧
      e.action check_8ce4bcdbcd26_63.handling = .yes :=
  recorded_iff check_8ce4bcdbcd26_63 e
example : tests check_8ce4bcdbcd26_63 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第三十条（节选）　跟踪检查，由执法检查组或者常务委员会委托的有关专门委员会、常务委员会工作机构实施，并向常务委员会提出报告。
明列事项的承办核对
-/
def check_7398f4c8ec8c_30 : Rule :=
  ⟨"跟踪检查", .matter, "执法检查组或者常务委员会委托的有关专门委员会、常务委员会工作机构实施，并向常务委员会提出报告"⟩
theorem rule_7398f4c8ec8c_30 (e : Evidence) :
    review check_7398f4c8ec8c_30 e = .recorded ↔ e.scope check_7398f4c8ec8c_30.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_7398f4c8ec8c_30 e = .yes ∧ e.office check_7398f4c8ec8c_30.handling = .yes ∧
      e.action check_7398f4c8ec8c_30.handling = .yes :=
  recorded_iff check_7398f4c8ec8c_30 e
example : tests check_7398f4c8ec8c_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第四十六条（节选）　人民政府、人民法院和人民检察院提出撤职案的，由其负责人在常务委员会会议上作关于撤职案的说明。
明示前提的承办核对
-/
def check_7398f4c8ec8c_46 : Rule :=
  ⟨"人民政府、人民法院和人民检察院提出撤职案的", .ifCase, "其负责人在常务委员会会议上作关于撤职案的说明"⟩
theorem rule_7398f4c8ec8c_46 (e : Evidence) :
    review check_7398f4c8ec8c_46 e = .recorded ↔ e.scope check_7398f4c8ec8c_46.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_7398f4c8ec8c_46 e = .yes ∧ e.office check_7398f4c8ec8c_46.handling = .yes ∧
      e.action check_7398f4c8ec8c_46.handling = .yes :=
  recorded_iff check_7398f4c8ec8c_46 e
example : tests check_7398f4c8ec8c_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第九条（节选）　土地使用权出让，由市、县土地管理部门与土地使用者签订书面合同。
明列事项的承办核对
-/
def check_fda55aeaff0f_9 : Rule :=
  ⟨"土地使用权出让", .matter, "市、县土地管理部门与土地使用者签订书面合同"⟩
theorem rule_fda55aeaff0f_9 (e : Evidence) :
    review check_fda55aeaff0f_9 e = .recorded ↔ e.scope check_fda55aeaff0f_9.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_fda55aeaff0f_9 e = .yes ∧ e.office check_fda55aeaff0f_9.handling = .yes ∧
      e.action check_fda55aeaff0f_9.handling = .yes :=
  recorded_iff check_fda55aeaff0f_9 e
example : tests check_fda55aeaff0f_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第十五条（节选）　本省境内长江干流、汉江干流及其重要支流和重要湖泊、水库等的水功能区划，由省人民政府生态环境主管部门会同省水行政主管部门和有关部门拟定，报省人民政府批准，并向社会公告，同时报国务院生态环境主管部门和水行政主管部门备案。
明列事项的承办核对
-/
def check_516d8b90dda1_15 : Rule :=
  ⟨"本省境内长江干流、汉江干流及其重要支流和重要湖泊、水库等的水功能区划", .matter, "省人民政府生态环境主管部门会同省水行政主管部门和有关部门拟定，报省人民政府批准，并向社会公告，同时报国务院生态环境主管部门和水行政主管部门备案"⟩
theorem rule_516d8b90dda1_15 (e : Evidence) :
    review check_516d8b90dda1_15 e = .recorded ↔ e.scope check_516d8b90dda1_15.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_516d8b90dda1_15 e = .yes ∧ e.office check_516d8b90dda1_15.handling = .yes ∧
      e.action check_516d8b90dda1_15.handling = .yes :=
  recorded_iff check_516d8b90dda1_15 e
example : tests check_516d8b90dda1_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第十三条（节选）　限定船舶航行速度的标志，由省交通行政主管部门与省水行政主管部门商定后设置。
明列事项的承办核对
-/
def check_b04108c9d107_13 : Rule :=
  ⟨"限定船舶航行速度的标志", .matter, "省交通行政主管部门与省水行政主管部门商定后设置"⟩
theorem rule_b04108c9d107_13 (e : Evidence) :
    review check_b04108c9d107_13 e = .recorded ↔ e.scope check_b04108c9d107_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b04108c9d107_13 e = .yes ∧ e.office check_b04108c9d107_13.handling = .yes ∧
      e.action check_b04108c9d107_13.handling = .yes :=
  recorded_iff check_b04108c9d107_13 e
example : tests check_b04108c9d107_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省林业管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d37cb345b9
原文节选
第六条（节选）　跨市（州）、县（市）的，由上一级人民政府或其指定的机关处理。
明示前提的承办核对
-/
def check_f689939c800a_6 : Rule :=
  ⟨"跨市（州）、县（市）的", .ifCase, "上一级人民政府或其指定的机关处理"⟩
theorem rule_f689939c800a_6 (e : Evidence) :
    review check_f689939c800a_6 e = .recorded ↔ e.scope check_f689939c800a_6.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f689939c800a_6 e = .yes ∧ e.office check_f689939c800a_6.handling = .yes ∧
      e.action check_f689939c800a_6.handling = .yes :=
  recorded_iff check_f689939c800a_6 e
example : tests check_f689939c800a_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省民用机场净空安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810f80a5161
原文节选
第二十六条（节选）　对此造成的损失，由修建、种植、设置该障碍物的单位和个人承担。
明列事项的承办核对
-/
def check_d4fdb04e05a8_26 : Rule :=
  ⟨"对此造成的损失", .matter, "修建、种植、设置该障碍物的单位和个人承担"⟩
theorem rule_d4fdb04e05a8_26 (e : Evidence) :
    review check_d4fdb04e05a8_26 e = .recorded ↔ e.scope check_d4fdb04e05a8_26.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d4fdb04e05a8_26 e = .yes ∧ e.office check_d4fdb04e05a8_26.handling = .yes ∧
      e.action check_d4fdb04e05a8_26.handling = .yes :=
  recorded_iff check_d4fdb04e05a8_26 e
example : tests check_d4fdb04e05a8_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖北省矿产资源开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a6aa619c9
原文节选
第十三条（节选）　采矿权登记后，由矿区所在地的地质矿产管理部门按照颁发采矿许可证的主管部门出具的书面通知和矿区范围图予以公告，并可根据采矿权人的申请，组织埋设界桩或者设置地面标志。
所列节点之后的承办核对
-/
def check_5816917c217b_13 : Rule :=
  ⟨"采矿权登记后", .later, "矿区所在地的地质矿产管理部门按照颁发采矿许可证的主管部门出具的书面通知和矿区范围图予以公告，并可根据采矿权人的申请，组织埋设界桩或者设置地面标志"⟩
theorem rule_5816917c217b_13 (e : Evidence) :
    review check_5816917c217b_13 e = .recorded ↔ e.scope check_5816917c217b_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_5816917c217b_13 e = .yes ∧ e.office check_5816917c217b_13.handling = .yes ∧
      e.action check_5816917c217b_13.handling = .yes :=
  recorded_iff check_5816917c217b_13 e
example : tests check_5816917c217b_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第八十五条（节选）　食品生产加工小作坊、小餐饮的规模标准，由市（州）人民政府根据本地的实际情况具体确定。
明列事项的承办核对
-/
def check_73230c315ebb_85 : Rule :=
  ⟨"食品生产加工小作坊、小餐饮的规模标准", .matter, "市（州）人民政府根据本地的实际情况具体确定"⟩
theorem rule_73230c315ebb_85 (e : Evidence) :
    review check_73230c315ebb_85 e = .recorded ↔ e.scope check_73230c315ebb_85.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_73230c315ebb_85 e = .yes ∧ e.office check_73230c315ebb_85.handling = .yes ∧
      e.action check_73230c315ebb_85.handling = .yes :=
  recorded_iff check_73230c315ebb_85 e
example : tests check_73230c315ebb_85 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
