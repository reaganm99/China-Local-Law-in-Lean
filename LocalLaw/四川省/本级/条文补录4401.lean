import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《四川省《中华人民共和国农业技术推广法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128130e655398
原文节选
第七条（节选）　对在农业技术推广工作中取得显著成绩的单位和个人，由省农业技术推广部门会同有关部门按照有关规定给予表彰奖励。
会同分工核对
-/
def check_ad07597c7608_7 : Rule := ⟨"对在农业技术推广工作中取得显著成绩的单位和个人，", "省农业技术推广部门", .assignment, .joint, "有关部门", "按照有关规定给予表彰奖励"⟩
theorem rule_ad07597c7608_7 (e : Evidence) :
    review check_ad07597c7608_7 e = outcome .assignment (e check_ad07597c7608_7).performed ∧
      outcome .assignment (e check_ad07597c7608_7).performed ≠ .pending ↔
    corresponds check_ad07597c7608_7 e ∧ outcome .assignment (e check_ad07597c7608_7).performed ≠ .pending :=
  review_iff check_ad07597c7608_7 e
example : tests check_ad07597c7608_7 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文节选
第十四条（节选）　省级、市级、县级文物保护单位的建设控制地带，经省人民政府批准后，分别由省、市、县人民政府的文物行政主管部门会同建设、规划行政主管部门划定并公布。
会同分工核对
-/
def check_3c5f79f45f1b_14 : Rule := ⟨"省级、市级、县级文物保护单位的建设控制地带，经省人民政府批准后，分别", "省、市、县人民政府的文物行政主管部门", .assignment, .joint, "建设、规划行政主管部门", "划定并公布"⟩
theorem rule_3c5f79f45f1b_14 (e : Evidence) :
    review check_3c5f79f45f1b_14 e = outcome .assignment (e check_3c5f79f45f1b_14).performed ∧
      outcome .assignment (e check_3c5f79f45f1b_14).performed ≠ .pending ↔
    corresponds check_3c5f79f45f1b_14 e ∧ outcome .assignment (e check_3c5f79f45f1b_14).performed ≠ .pending :=
  review_iff check_3c5f79f45f1b_14 e
example : tests check_3c5f79f45f1b_14 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第二十二条（节选）　全省和跨市、州的水中长期供求规划，由省水行政主管部门会同有关部门制订，经省人民政府发展和改革部门批准后执行。
会同分工核对
-/
def check_86573cdf3649_22 : Rule := ⟨"全省和跨市、州的水中长期供求规划，", "省水行政主管部门", .assignment, .joint, "有关部门", "制订，经省人民政府发展和改革部门批准后执行"⟩
theorem rule_86573cdf3649_22 (e : Evidence) :
    review check_86573cdf3649_22 e = outcome .assignment (e check_86573cdf3649_22).performed ∧
      outcome .assignment (e check_86573cdf3649_22).performed ≠ .pending ↔
    corresponds check_86573cdf3649_22 e ∧ outcome .assignment (e check_86573cdf3649_22).performed ≠ .pending :=
  review_iff check_86573cdf3649_22 e
example : tests check_86573cdf3649_22 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文节选
第五十条（节选）　农业机械补贴产品生产或者销售企业骗取农业机械补贴资金的，由县级以上地方人民政府财政部门会同农业农村主管部门依法追回有关资金；
会同分工核对
-/
def check_bd4995be051a_50 : Rule := ⟨"农业机械补贴产品生产或者销售企业骗取农业机械补贴资金的，", "县级以上地方人民政府财政部门", .assignment, .joint, "农业农村主管部门", "依法追回有关资金"⟩
theorem rule_bd4995be051a_50 (e : Evidence) :
    review check_bd4995be051a_50 e = outcome .assignment (e check_bd4995be051a_50).performed ∧
      outcome .assignment (e check_bd4995be051a_50).performed ≠ .pending ↔
    corresponds check_bd4995be051a_50 e ∧ outcome .assignment (e check_bd4995be051a_50).performed ≠ .pending :=
  review_iff check_bd4995be051a_50 e
example : tests check_bd4995be051a_50 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《四川省古籍保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24d140007c4d
原文节选
第二条（节选）　具体范围由省人民政府文化主管部门会同相关部门确定并公布。
会同分工核对
-/
def check_6e8a1f28d88d_2 : Rule := ⟨"具体范围", "省人民政府文化主管部门", .assignment, .joint, "相关部门", "确定并公布"⟩
theorem rule_6e8a1f28d88d_2 (e : Evidence) :
    review check_6e8a1f28d88d_2 e = outcome .assignment (e check_6e8a1f28d88d_2).performed ∧
      outcome .assignment (e check_6e8a1f28d88d_2).performed ≠ .pending ↔
    corresponds check_6e8a1f28d88d_2 e ∧ outcome .assignment (e check_6e8a1f28d88d_2).performed ≠ .pending :=
  review_iff check_6e8a1f28d88d_2 e
example : tests check_6e8a1f28d88d_2 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第八条（节选）　具体标准由省价格主管部门会同省司法行政部门根据四川经济社会发展水平，综合考虑不同鉴定项目的难易程度和成本依法制定，做到科学、合理、合法。
会同分工核对
-/
def check_7268988f6dfc_8 : Rule := ⟨"具体标准", "省价格主管部门", .assignment, .joint, "省司法行政部门", "根据四川经济社会发展水平，综合考虑不同鉴定项目的难易程度和成本依法制定，做到科学、合理、合法"⟩
theorem rule_7268988f6dfc_8 (e : Evidence) :
    review check_7268988f6dfc_8 e = outcome .assignment (e check_7268988f6dfc_8).performed ∧
      outcome .assignment (e check_7268988f6dfc_8).performed ≠ .pending ↔
    corresponds check_7268988f6dfc_8 e ∧ outcome .assignment (e check_7268988f6dfc_8).performed ≠ .pending :=
  review_iff check_7268988f6dfc_8 e
example : tests check_7268988f6dfc_8 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第二十四条（节选）　年度地质灾害趋势预测由县级以上地方人民政府自然资源主管部门会同气象主管部门提出，作为年度地质灾害防治方案的内容，每年汛期前向社会公布。
会同分工核对
-/
def check_8e7ec063d542_24 : Rule := ⟨"年度地质灾害趋势预测", "县级以上地方人民政府自然资源主管部门", .assignment, .joint, "气象主管部门", "提出，作为年度地质灾害防治方案的内容，每年汛期前向社会公布"⟩
theorem rule_8e7ec063d542_24 (e : Evidence) :
    review check_8e7ec063d542_24 e = outcome .assignment (e check_8e7ec063d542_24).performed ∧
      outcome .assignment (e check_8e7ec063d542_24).performed ≠ .pending ↔
    corresponds check_8e7ec063d542_24 e ∧ outcome .assignment (e check_8e7ec063d542_24).performed ≠ .pending :=
  review_iff check_8e7ec063d542_24 e
example : tests check_8e7ec063d542_24 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第十条（节选）　没有成立项目法人的大中型水利水电工程，由项目主管部门会同移民区和移民安置区的县级以上地方人民政府负责编制移民安置规划大纲和移民安置规划。
会同分工核对
-/
def check_eec87d4dc73c_10 : Rule := ⟨"没有成立项目法人的大中型水利水电工程，", "项目主管部门", .assignment, .joint, "移民区和移民安置区的县级以上地方人民政府", "负责编制移民安置规划大纲和移民安置规划"⟩
theorem rule_eec87d4dc73c_10 (e : Evidence) :
    review check_eec87d4dc73c_10 e = outcome .assignment (e check_eec87d4dc73c_10).performed ∧
      outcome .assignment (e check_eec87d4dc73c_10).performed ≠ .pending ↔
    corresponds check_eec87d4dc73c_10 e ∧ outcome .assignment (e check_eec87d4dc73c_10).performed ≠ .pending :=
  review_iff check_eec87d4dc73c_10 e
example : tests check_eec87d4dc73c_10 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第四十九条（节选）　信仰伊斯兰教的本省公民前往国外朝觐，按照国家有关规定，由省、市（州）、县（市、区）伊斯兰教团体协助中国伊斯兰教协会做好朝觐组织工作。
协助分工核对
-/
def check_41b71eea06fb_49 : Rule := ⟨"信仰伊斯兰教的本省公民前往国外朝觐，按照国家有关规定，", "省、市（州）、县（市、区）伊斯兰教团体", .assignment, .assist, "中国伊斯兰教协会", "做好朝觐组织工作"⟩
theorem rule_41b71eea06fb_49 (e : Evidence) :
    review check_41b71eea06fb_49 e = outcome .assignment (e check_41b71eea06fb_49).performed ∧
      outcome .assignment (e check_41b71eea06fb_49).performed ≠ .pending ↔
    corresponds check_41b71eea06fb_49 e ∧ outcome .assignment (e check_41b71eea06fb_49).performed ≠ .pending :=
  review_iff check_41b71eea06fb_49 e
example : tests check_41b71eea06fb_49 =
    [.otherArrangement, .assigned, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文节选
第二十二条（节选）　体格检查开始前，县级以上地方人民政府征兵办公室应当会同同级卫生健康部门，组织参加征兵体格检查工作的人员进行培训，掌握征兵体格检查相关规定、信息化管理系统操作使用、工作纪律要求等内容，保证体格检查工作质量。
会同办理义务核对
-/
def check_426e0aff018a_22 : Rule := ⟨"体格检查开始前，", "县级以上地方人民政府征兵办公室", .duty, .joint, "同级卫生健康部门", "组织参加征兵体格检查工作的人员进行培训，掌握征兵体格检查相关规定、信息化管理系统操作使用、工作纪律要求等内容，保证体格检查工作质量"⟩
theorem rule_426e0aff018a_22 (e : Evidence) :
    review check_426e0aff018a_22 e = outcome .duty (e check_426e0aff018a_22).performed ∧
      outcome .duty (e check_426e0aff018a_22).performed ≠ .pending ↔
    corresponds check_426e0aff018a_22 e ∧ outcome .duty (e check_426e0aff018a_22).performed ≠ .pending :=
  review_iff check_426e0aff018a_22 e
example : tests check_426e0aff018a_22 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第二十六条（节选）　水闸涉及通航的，由水行政主管部门会同交通运输行政主管部门根据有关法律、法规共同划定水闸管理范围和保护范围；
会同分工核对
-/
def check_1ef748246169_26 : Rule := ⟨"水闸涉及通航的，", "水行政主管部门", .assignment, .joint, "交通运输行政主管部门", "根据有关法律、法规共同划定水闸管理范围和保护范围"⟩
theorem rule_1ef748246169_26 (e : Evidence) :
    review check_1ef748246169_26 e = outcome .assignment (e check_1ef748246169_26).performed ∧
      outcome .assignment (e check_1ef748246169_26).performed ≠ .pending ↔
    corresponds check_1ef748246169_26 e ∧ outcome .assignment (e check_1ef748246169_26).performed ≠ .pending :=
  review_iff check_1ef748246169_26 e
example : tests check_1ef748246169_26 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第一百零五条（节选）　尚未实现水、电、气等计量装置专有部分一户一表分户计量的老旧小区（院落），业主、物业使用人、物业服务人和专业经营单位应当配合地方人民政府采取措施逐步改造，实现分户计量。
配合办理义务核对
-/
def check_c3961b007c34_105 : Rule := ⟨"尚未实现水、电、气等计量装置专有部分一户一表分户计量的老旧小区（院落），", "业主、物业使用人、物业服务人和专业经营单位", .duty, .cooperate, "地方人民政府", "采取措施逐步改造，实现分户计量"⟩
theorem rule_c3961b007c34_105 (e : Evidence) :
    review check_c3961b007c34_105 e = outcome .duty (e check_c3961b007c34_105).performed ∧
      outcome .duty (e check_c3961b007c34_105).performed ≠ .pending ↔
    corresponds check_c3961b007c34_105 e ∧ outcome .duty (e check_c3961b007c34_105).performed ≠ .pending :=
  review_iff check_c3961b007c34_105 e
example : tests check_c3961b007c34_105 =
    [.otherArrangement, .otherArrangement, .fulfilled, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《四川省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b326554275b2
原文节选
第十四条（节选）　社会保障卡一卡通应用事项清单由省人力资源社会保障部门会同有关部门编制，并按照程序审批后向社会公布实施。
会同分工核对
-/
def check_8b2d32049fc0_14 : Rule := ⟨"社会保障卡一卡通应用事项清单", "省人力资源社会保障部门", .assignment, .joint, "有关部门", "编制，并按照程序审批后向社会公布实施"⟩
theorem rule_8b2d32049fc0_14 (e : Evidence) :
    review check_8b2d32049fc0_14 e = outcome .assignment (e check_8b2d32049fc0_14).performed ∧
      outcome .assignment (e check_8b2d32049fc0_14).performed ≠ .pending ↔
    corresponds check_8b2d32049fc0_14 e ∧ outcome .assignment (e check_8b2d32049fc0_14).performed ≠ .pending :=
  review_iff check_8b2d32049fc0_14 e
example : tests check_8b2d32049fc0_14 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第八十三条（节选）　食品溯源公共服务平台重点监管品种食品目录由省市场监督管理部门会同同级农业农村、粮食和储备等部门共同制定。
会同分工核对
-/
def check_d040942681ff_83 : Rule := ⟨"食品溯源公共服务平台重点监管品种食品目录", "省市场监督管理部门", .assignment, .joint, "同级农业农村、粮食和储备等部门", "共同制定"⟩
theorem rule_d040942681ff_83 (e : Evidence) :
    review check_d040942681ff_83 e = outcome .assignment (e check_d040942681ff_83).performed ∧
      outcome .assignment (e check_d040942681ff_83).performed ≠ .pending ↔
    corresponds check_d040942681ff_83 e ∧ outcome .assignment (e check_d040942681ff_83).performed ≠ .pending :=
  review_iff check_d040942681ff_83 e
example : tests check_d040942681ff_83 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
