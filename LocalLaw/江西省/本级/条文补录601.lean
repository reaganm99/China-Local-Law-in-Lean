import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文节选
第十条（节选）　有关部门、专家和公众对《详细规划》草案提出重大异议的，省人民政府林业主管部门应当通过召开论证会、听证会等方式进行论证。
分句条件义务
-/
def check_ecad950d4b36_10 : Branch := ⟨.d, "有关部门、专家和公众对《详细规划》草案提出重大异议的", "省人民政府林业主管部门", "通过召开论证会、听证会等方式进行论证", ""⟩
theorem rule_ecad950d4b36_10 (e) :
    evaluate check_ecad950d4b36_10 e = .opposed ↔ Violated check_ecad950d4b36_10 e :=
  conflict_iff _ _
example : tests check_ecad950d4b36_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文节选
第二十二条（节选）　生态环境主管部门在审批环境影响报告文件时，应当征求省野生动植物主管部门的意见。
分句条件义务
-/
def check_ecad950d4b36_22 : Branch := ⟨.d, "生态环境主管部门在审批环境影响报告文件时", "", "征求省野生动植物主管部门的意见", ""⟩
theorem rule_ecad950d4b36_22 (e) :
    evaluate check_ecad950d4b36_22 e = .opposed ↔ Violated check_ecad950d4b36_22 e :=
  conflict_iff _ _
example : tests check_ecad950d4b36_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文节选
第二十四条（节选）　施工结束后，应当及时清理场地、恢复环境原貌。
分句条件义务
-/
def check_ecad950d4b36_24 : Branch := ⟨.d, "施工结束后", "", "及时清理场地、恢复环境原貌", ""⟩
theorem rule_ecad950d4b36_24 (e) :
    evaluate check_ecad950d4b36_24 e = .opposed ↔ Violated check_ecad950d4b36_24 e :=
  conflict_iff _ _
example : tests check_ecad950d4b36_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第二十六条（节选）　经调解达成协议的，应当制作调解书；
分句条件义务
-/
def check_a0df11f840b3_26 : Branch := ⟨.d, "经调解达成协议的", "", "制作调解书", ""⟩
theorem rule_a0df11f840b3_26 (e) :
    evaluate check_a0df11f840b3_26 e = .opposed ↔ Violated check_a0df11f840b3_26 e :=
  conflict_iff _ _
example : tests check_a0df11f840b3_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第三十八条（节选）　广告中涉及专利产品或者专利技术的，应当标明专利号，并提供专利有效证明文件；
条件下的两项义务
-/
def check_a0df11f840b3_38 : Branch := ⟨.dd, "广告中涉及专利产品或者专利技术的", "", "标明专利号", "提供专利有效证明文件"⟩
theorem rule_a0df11f840b3_38 (e) :
    evaluate check_a0df11f840b3_38 e = .opposed ↔ Violated check_a0df11f840b3_38 e :=
  conflict_iff _ _
example : tests check_a0df11f840b3_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第十二条（节选）　学校不得举行或者变相举行与入学挂钩的各种考试，不得将各种学科竞赛成绩和考级证书等作为入学和编班的依据。
两项禁止
-/
def check_2df52d3c7884_12 : Branch := ⟨.bb, "", "学校", "举行或者变相举行与入学挂钩的各种考试", "将各种学科竞赛成绩和考级证书等作为入学和编班的依据"⟩
theorem rule_2df52d3c7884_12 (e) :
    evaluate check_2df52d3c7884_12 e = .opposed ↔ Violated check_2df52d3c7884_12 e :=
  conflict_iff _ _
example : tests check_2df52d3c7884_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第二十三条（节选）　任何单位和个人不得以任何名义改变或者变相改变公办学校的性质，不得侵占、破坏学校的校舍、场地和教育教学设施设备。
两项禁止
-/
def check_2df52d3c7884_23 : Branch := ⟨.bb, "", "任何单位和个人", "以任何名义改变或者变相改变公办学校的性质", "侵占、破坏学校的校舍、场地和教育教学设施设备"⟩
theorem rule_2df52d3c7884_23 (e) :
    evaluate check_2df52d3c7884_23 e = .opposed ↔ Violated check_2df52d3c7884_23 e :=
  conflict_iff _ _
example : tests check_2df52d3c7884_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第二十七条（节选）　对需要维修、改造的，应当及时维修、改造。
分句条件义务
-/
def check_2df52d3c7884_27 : Branch := ⟨.d, "对需要维修、改造的", "", "及时维修、改造", ""⟩
theorem rule_2df52d3c7884_27 (e) :
    evaluate check_2df52d3c7884_27 e = .opposed ↔ Violated check_2df52d3c7884_27 e :=
  conflict_iff _ _
example : tests check_2df52d3c7884_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第五十九条（节选）　任何单位和个人不得克扣、侵占、截留和挪用，不得向学校非法收取或者摊派费用。
两项禁止
-/
def check_2df52d3c7884_59 : Branch := ⟨.bb, "", "任何单位和个人", "克扣、侵占、截留和挪用", "向学校非法收取或者摊派费用"⟩
theorem rule_2df52d3c7884_59 (e) :
    evaluate check_2df52d3c7884_59 e = .opposed ↔ Violated check_2df52d3c7884_59 e :=
  conflict_iff _ _
example : tests check_2df52d3c7884_59 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369ab06791091
原文节选
第十九条（节选）　质询案以口头答复的，应当由受质询机关负责人到会答复；
分句条件义务
-/
def check_7056a9596333_19 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关负责人到会答复", ""⟩
theorem rule_7056a9596333_19 (e) :
    evaluate check_7056a9596333_19 e = .opposed ↔ Violated check_7056a9596333_19 e :=
  conflict_iff _ _
example : tests check_7056a9596333_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文节选
第九条（节选）　有关部门、专家和公众对井冈山风景名胜区详细规划草案提出重大异议的，省人民政府林业主管部门应当进行听证。
分句条件义务
-/
def check_764ab554921e_9 : Branch := ⟨.d, "有关部门、专家和公众对井冈山风景名胜区详细规划草案提出重大异议的", "省人民政府林业主管部门", "进行听证", ""⟩
theorem rule_764ab554921e_9 (e) :
    evaluate check_764ab554921e_9 e = .opposed ↔ Violated check_764ab554921e_9 e :=
  conflict_iff _ _
example : tests check_764ab554921e_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文节选
第十一条（节选）　井冈山市人民政府编制城市规划和批准镇规划、乡村规划涉及井冈山风景名胜区以及外围保护地带的，应当与井冈山风景名胜区规划相衔接，并书面征求井冈山管理局的意见。
条件下的两项义务
-/
def check_764ab554921e_11 : Branch := ⟨.dd, "井冈山市人民政府编制城市规划和批准镇规划、乡村规划涉及井冈山风景名胜区以及外围保护地带的", "", "与井冈山风景名胜区规划相衔接", "书面征求井冈山管理局的意见"⟩
theorem rule_764ab554921e_11 (e) :
    evaluate check_764ab554921e_11 e = .opposed ↔ Violated check_764ab554921e_11 e :=
  conflict_iff _ _
example : tests check_764ab554921e_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文节选
第十五条（节选）　因科学研究和生态环境保护治理确需进入的，应当向井冈山管理局提出申请，按照有关规定办理批准手续。
分句条件义务
-/
def check_764ab554921e_15 : Branch := ⟨.d, "因科学研究和生态环境保护治理确需进入的", "", "向井冈山管理局提出申请，按照有关规定办理批准手续", ""⟩
theorem rule_764ab554921e_15 (e) :
    evaluate check_764ab554921e_15 e = .opposed ↔ Violated check_764ab554921e_15 e :=
  conflict_iff _ _
example : tests check_764ab554921e_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文节选
第十七条（节选）　已经建设的，应当按照井冈山风景名胜区规划逐步迁出。
分句条件义务
-/
def check_764ab554921e_17 : Branch := ⟨.d, "已经建设的", "", "按照井冈山风景名胜区规划逐步迁出", ""⟩
theorem rule_764ab554921e_17 (e) :
    evaluate check_764ab554921e_17 e = .opposed ↔ Violated check_764ab554921e_17 e :=
  conflict_iff _ _
example : tests check_764ab554921e_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文节选
第三十二条（节选）　井冈山管理局不得从事以营利为目的的经营活动，不得将规划、管理和监督等行政管理职能委托给企业或者个人行使。
两项禁止
-/
def check_764ab554921e_32 : Branch := ⟨.bb, "", "井冈山管理局", "从事以营利为目的的经营活动", "将规划、管理和监督等行政管理职能委托给企业或者个人行使"⟩
theorem rule_764ab554921e_32 (e) :
    evaluate check_764ab554921e_32 e = .opposed ↔ Violated check_764ab554921e_32 e :=
  conflict_iff _ _
example : tests check_764ab554921e_32 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文节选
第十四条（节选）　未经交工验收或者交工验收不合格的，不得投入试运营；
分句条件禁止
-/
def check_27bf1934bd0d_14 : Branch := ⟨.b, "未经交工验收或者交工验收不合格的", "", "投入试运营", ""⟩
theorem rule_27bf1934bd0d_14 (e) :
    evaluate check_27bf1934bd0d_14 e = .opposed ↔ Violated check_27bf1934bd0d_14 e :=
  conflict_iff _ _
example : tests check_27bf1934bd0d_14 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第二十四条（节选）　印制者承接印制产品标识、名优标志、认证标志、防伪标志或者含以上所列标识、标志的包装物和铭牌时，应当查验有关证明文件，并复印留存。
条件下的两项义务
-/
def check_4fa737f7272e_24 : Branch := ⟨.dd, "印制者承接印制产品标识、名优标志、认证标志、防伪标志或者含以上所列标识、标志的包装物和铭牌时", "", "查验有关证明文件", "复印留存"⟩
theorem rule_4fa737f7272e_24 (e) :
    evaluate check_4fa737f7272e_24 e = .opposed ↔ Violated check_4fa737f7272e_24 e :=
  conflict_iff _ _
example : tests check_4fa737f7272e_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文节选
第二十五条（节选）　经营性人力资源服务机构从事职业中介活动的，应当依法向其所在地的县级人民政府人力资源和社会保障主管部门申请行政许可，取得人力资源服务许可证。
分句条件义务
-/
def check_c2c209d22cd7_25 : Branch := ⟨.d, "经营性人力资源服务机构从事职业中介活动的", "", "依法向其所在地的县级人民政府人力资源和社会保障主管部门申请行政许可，取得人力资源服务许可证", ""⟩
theorem rule_c2c209d22cd7_25 (e) :
    evaluate check_c2c209d22cd7_25 e = .opposed ↔ Violated check_c2c209d22cd7_25 e :=
  conflict_iff _ _
example : tests check_c2c209d22cd7_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第十二条（节选）　不提请审议的，应当向常务委员会会议报告或者向提案人说明。
分句条件义务
-/
def check_5b9d75f7c1e4_12 : Branch := ⟨.d, "不提请审议的", "", "向常务委员会会议报告或者向提案人说明", ""⟩
theorem rule_5b9d75f7c1e4_12 (e) :
    evaluate check_5b9d75f7c1e4_12 e = .opposed ↔ Violated check_5b9d75f7c1e4_12 e :=
  conflict_iff _ _
example : tests check_5b9d75f7c1e4_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第三十八条（节选）　省人民代表大会会议有选举事项时，应当依照国家有关法律规定，制定选举办法。
分句条件义务
-/
def check_c00bf9c04d49_38 : Branch := ⟨.d, "省人民代表大会会议有选举事项时", "", "依照国家有关法律规定，制定选举办法", ""⟩
theorem rule_c00bf9c04d49_38 (e) :
    evaluate check_c00bf9c04d49_38 e = .opposed ↔ Violated check_c00bf9c04d49_38 e :=
  conflict_iff _ _
example : tests check_c00bf9c04d49_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第八条（节选）　企业工会有会员二十五人以上的，应当建立工会委员会；
分句条件义务
-/
def check_12f2dd1ceadb_8 : Branch := ⟨.d, "企业工会有会员二十五人以上的", "", "建立工会委员会", ""⟩
theorem rule_12f2dd1ceadb_8 (e) :
    evaluate check_12f2dd1ceadb_8 e = .opposed ↔ Violated check_12f2dd1ceadb_8 e :=
  conflict_iff _ _
example : tests check_12f2dd1ceadb_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第四十六条（节选）　造成企业工会财产损失的，应当依法赔偿；
分句条件义务
-/
def check_12f2dd1ceadb_46 : Branch := ⟨.d, "造成企业工会财产损失的", "", "依法赔偿", ""⟩
theorem rule_12f2dd1ceadb_46 (e) :
    evaluate check_12f2dd1ceadb_46 e = .opposed ↔ Violated check_12f2dd1ceadb_46 e :=
  conflict_iff _ _
example : tests check_12f2dd1ceadb_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a554b9811872
原文节选
第七条（节选）　企业代表组织应当依法规范自身行为，不得干扰企业正常生产经营活动或者侵害企业权益。
义务与禁止
-/
def check_0b1dfaaef8bd_7 : Branch := ⟨.db, "", "企业代表组织", "依法规范自身行为", "干扰企业正常生产经营活动或者侵害企业权益"⟩
theorem rule_0b1dfaaef8bd_7 (e) :
    evaluate check_0b1dfaaef8bd_7 e = .opposed ↔ Violated check_0b1dfaaef8bd_7 e :=
  conflict_iff _ _
example : tests check_0b1dfaaef8bd_7 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a554b9811872
原文节选
第十七条（节选）　行政机关不得要求企业签订与税收法律、法规相抵触的协议，不得违规向企业提前征税或者摊派税款。
两项禁止
-/
def check_0b1dfaaef8bd_17 : Branch := ⟨.bb, "", "行政机关", "要求企业签订与税收法律、法规相抵触的协议", "违规向企业提前征税或者摊派税款"⟩
theorem rule_0b1dfaaef8bd_17 (e) :
    evaluate check_0b1dfaaef8bd_17 e = .opposed ↔ Violated check_0b1dfaaef8bd_17 e :=
  conflict_iff _ _
example : tests check_0b1dfaaef8bd_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10
原文节选
第六条（节选）　没有依据或者未经国务院批准的，不得向企业收取行政事业性费用。
分句条件禁止
-/
def check_9c6fca3bdf23_6 : Branch := ⟨.b, "没有依据或者未经国务院批准的", "", "向企业收取行政事业性费用", ""⟩
theorem rule_9c6fca3bdf23_6 (e) :
    evaluate check_9c6fca3bdf23_6 e = .opposed ↔ Violated check_9c6fca3bdf23_6 e :=
  conflict_iff _ _
example : tests check_9c6fca3bdf23_6 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10
原文节选
第七条（节选）　行政事业性收费项目被取消或者收费标准发生变化的，应当及时公布。
分句条件义务
-/
def check_9c6fca3bdf23_7 : Branch := ⟨.d, "行政事业性收费项目被取消或者收费标准发生变化的", "", "及时公布", ""⟩
theorem rule_9c6fca3bdf23_7 (e) :
    evaluate check_9c6fca3bdf23_7 e = .opposed ↔ Violated check_9c6fca3bdf23_7 e :=
  conflict_iff _ _
example : tests check_9c6fca3bdf23_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第十八条（节选）　各级人民政府及有关部门应当实行全国统一的市场准入负面清单制度，不得另行制定市场准入性质的负面清单。
义务与禁止
-/
def check_abfeea60a4d5_18 : Branch := ⟨.db, "", "各级人民政府及有关部门", "实行全国统一的市场准入负面清单制度", "另行制定市场准入性质的负面清单"⟩
theorem rule_abfeea60a4d5_18 (e) :
    evaluate check_abfeea60a4d5_18 e = .opposed ↔ Violated check_abfeea60a4d5_18 e :=
  conflict_iff _ _
example : tests check_abfeea60a4d5_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第二十一条（节选）　给市场主体造成损失的，应当依法予以相应补偿。
分句条件义务
-/
def check_abfeea60a4d5_21 : Branch := ⟨.d, "给市场主体造成损失的", "", "依法予以相应补偿", ""⟩
theorem rule_abfeea60a4d5_21 (e) :
    evaluate check_abfeea60a4d5_21 e = .opposed ↔ Violated check_abfeea60a4d5_21 e :=
  conflict_iff _ _
example : tests check_abfeea60a4d5_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第四十五条（节选）　口岸经营服务单位应当在经营场所主动向社会公布服务内容和收费标准，不得利用优势地位设置不合理的收费项目。
义务与禁止
-/
def check_abfeea60a4d5_45 : Branch := ⟨.db, "", "口岸经营服务单位", "在经营场所主动向社会公布服务内容和收费标准", "利用优势地位设置不合理的收费项目"⟩
theorem rule_abfeea60a4d5_45 (e) :
    evaluate check_abfeea60a4d5_45 e = .opposed ↔ Violated check_abfeea60a4d5_45 e :=
  conflict_iff _ _
example : tests check_abfeea60a4d5_45 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第五十九条（节选）　采用非强制性手段能够达到行政管理目的的，不得实施行政强制；
分句条件禁止
-/
def check_abfeea60a4d5_59 : Branch := ⟨.b, "采用非强制性手段能够达到行政管理目的的", "", "实施行政强制", ""⟩
theorem rule_abfeea60a4d5_59 (e) :
    evaluate check_abfeea60a4d5_59 e = .opposed ↔ Violated check_abfeea60a4d5_59 e :=
  conflict_iff _ _
example : tests check_abfeea60a4d5_59 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第六十四条（节选）　无法解决的，应当及时告知并说明情况。
分句条件义务
-/
def check_abfeea60a4d5_64 : Branch := ⟨.d, "无法解决的", "", "及时告知并说明情况", ""⟩
theorem rule_abfeea60a4d5_64 (e) :
    evaluate check_abfeea60a4d5_64 e = .opposed ↔ Violated check_abfeea60a4d5_64 e :=
  conflict_iff _ _
example : tests check_abfeea60a4d5_64 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第二十七条（节选）　由各级人民政府或者村（居）民委员会组织实施示范改造的，建筑物、构筑物所有人或者使用人应当予以配合。
分句条件义务
-/
def check_ec49ceb88006_27 : Branch := ⟨.d, "由各级人民政府或者村（居）民委员会组织实施示范改造的", "建筑物、构筑物所有人或者使用人", "予以配合", ""⟩
theorem rule_ec49ceb88006_27 (e) :
    evaluate check_ec49ceb88006_27 e = .opposed ↔ Violated check_ec49ceb88006_27 e :=
  conflict_iff _ _
example : tests check_ec49ceb88006_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9959d7e07bd
原文节选
第十四条（节选）　对没有国家标准和行业标准的，应当依法制定企业标准，作为组织生产的依据；
分句条件义务
-/
def check_5d2f0703a737_14 : Branch := ⟨.d, "对没有国家标准和行业标准的", "", "依法制定企业标准，作为组织生产的依据", ""⟩
theorem rule_5d2f0703a737_14 (e) :
    evaluate check_5d2f0703a737_14 e = .opposed ↔ Violated check_5d2f0703a737_14 e :=
  conflict_iff _ _
example : tests check_5d2f0703a737_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省保护性开采的特定矿种管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9936e7c0833
原文节选
第十一条（节选）　开采保护性矿种的矿山企业在进行生产前，应当编制年度开采计划，并报矿区所在地县级人民政府自然资源主管部门备案。
条件下的两项义务
-/
def check_8c0f1066c9fe_11 : Branch := ⟨.dd, "开采保护性矿种的矿山企业在进行生产前", "", "编制年度开采计划", "报矿区所在地县级人民政府自然资源主管部门备案"⟩
theorem rule_8c0f1066c9fe_11 (e) :
    evaluate check_8c0f1066c9fe_11 e = .opposed ↔ Violated check_8c0f1066c9fe_11 e :=
  conflict_iff _ _
example : tests check_8c0f1066c9fe_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文节选
第二十条（节选）　新建居民住宅区的，县级以上人民政府自然资源主管部门应当将公共文化服务设施建设纳入控制性详细规划，并在规划条件中确定配套建设公共文化设施内容。
条件下的两项义务
-/
def check_4043d8a9983f_20 : Branch := ⟨.dd, "新建居民住宅区的", "县级以上人民政府自然资源主管部门", "将公共文化服务设施建设纳入控制性详细规划", "在规划条件中确定配套建设公共文化设施内容"⟩
theorem rule_4043d8a9983f_20 (e) :
    evaluate check_4043d8a9983f_20 e = .opposed ↔ Violated check_4043d8a9983f_20 e :=
  conflict_iff _ _
example : tests check_4043d8a9983f_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文节选
第二十八条（节选）　公共文化设施开放或者提供培训服务等收取费用的，应当报经县级以上人民政府有关部门批准；
分句条件义务
-/
def check_4043d8a9983f_28 : Branch := ⟨.d, "公共文化设施开放或者提供培训服务等收取费用的", "", "报经县级以上人民政府有关部门批准", ""⟩
theorem rule_4043d8a9983f_28 (e) :
    evaluate check_4043d8a9983f_28 e = .opposed ↔ Violated check_4043d8a9983f_28 e :=
  conflict_iff _ _
example : tests check_4043d8a9983f_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第十五条（节选）　原有公路永久性停止使用的，应当按照国家有关规定作报废处理，并向社会公告。
条件下的两项义务
-/
def check_831da815302e_15 : Branch := ⟨.dd, "原有公路永久性停止使用的", "", "按照国家有关规定作报废处理", "向社会公告"⟩
theorem rule_831da815302e_15 (e) :
    evaluate check_831da815302e_15 e = .opposed ↔ Violated check_831da815302e_15 e :=
  conflict_iff _ _
example : tests check_831da815302e_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第二十九条（节选）　影响交通安全的，应当及时通知公安机关交通管理部门处理。
分句条件义务
-/
def check_831da815302e_29 : Branch := ⟨.d, "影响交通安全的", "", "及时通知公安机关交通管理部门处理", ""⟩
theorem rule_831da815302e_29 (e) :
    evaluate check_831da815302e_29 e = .opposed ↔ Violated check_831da815302e_29 e :=
  conflict_iff _ _
example : tests check_831da815302e_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第四十条（节选）　涉及新增建设用地的，应当按照法律法规及有关规定办理。
分句条件义务
-/
def check_831da815302e_40 : Branch := ⟨.d, "涉及新增建设用地的", "", "按照法律法规及有关规定办理", ""⟩
theorem rule_831da815302e_40 (e) :
    evaluate check_831da815302e_40 e = .opposed ↔ Violated check_831da815302e_40 e :=
  conflict_iff _ _
example : tests check_831da815302e_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第四十八条（节选）　因改造等确需关闭收费站的，高速公路经营管理者应当事先报告省人民政府交通运输主管部门，并及时向社会公告。
条件下的两项义务
-/
def check_831da815302e_48 : Branch := ⟨.dd, "因改造等确需关闭收费站的", "高速公路经营管理者", "事先报告省人民政府交通运输主管部门", "及时向社会公告"⟩
theorem rule_831da815302e_48 (e) :
    evaluate check_831da815302e_48 e = .opposed ↔ Violated check_831da815302e_48 e :=
  conflict_iff _ _
example : tests check_831da815302e_48 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第六十四条（节选）　有关单位和个人应当配合，不得拒绝、阻碍。
义务与禁止
-/
def check_831da815302e_64 : Branch := ⟨.db, "", "有关单位和个人", "配合", "拒绝、阻碍"⟩
theorem rule_831da815302e_64 (e) :
    evaluate check_831da815302e_64 e = .opposed ↔ Violated check_831da815302e_64 e :=
  conflict_iff _ _
example : tests check_831da815302e_64 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第三十五条（节选）　对超限运输车辆进行检测时，不得影响其他车辆通行。
分句条件禁止
-/
def check_ce5dd1c93fb7_35 : Branch := ⟨.b, "对超限运输车辆进行检测时", "", "影响其他车辆通行", ""⟩
theorem rule_ce5dd1c93fb7_35 (e) :
    evaluate check_ce5dd1c93fb7_35 e = .opposed ↔ Violated check_ce5dd1c93fb7_35 e :=
  conflict_iff _ _
example : tests check_ce5dd1c93fb7_35 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第四十一条（节选）　因影响交通安全或者公路建设等原因需要实施拆迁的，应当依法予以补偿。
分句条件义务
-/
def check_ce5dd1c93fb7_41 : Branch := ⟨.d, "因影响交通安全或者公路建设等原因需要实施拆迁的", "", "依法予以补偿", ""⟩
theorem rule_ce5dd1c93fb7_41 (e) :
    evaluate check_ce5dd1c93fb7_41 e = .opposed ↔ Violated check_ce5dd1c93fb7_41 e :=
  conflict_iff _ _
example : tests check_ce5dd1c93fb7_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第四十八条（节选）　对公路、公路用地及公路附属设施造成污染的，应当负责清除或者承担清除费用。
分句条件义务
-/
def check_ce5dd1c93fb7_48 : Branch := ⟨.d, "对公路、公路用地及公路附属设施造成污染的", "", "负责清除或者承担清除费用", ""⟩
theorem rule_ce5dd1c93fb7_48 (e) :
    evaluate check_ce5dd1c93fb7_48 e = .opposed ↔ Violated check_ce5dd1c93fb7_48 e :=
  conflict_iff _ _
example : tests check_ce5dd1c93fb7_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776b45f220c8
原文节选
第二十三条（节选）　退役士兵待安排工作期间，安置地人民政府应当按照不低于当地最低生活水平的标准，按月发给生活补助费。
分句条件义务
-/
def check_e2edd1c806f3_23 : Branch := ⟨.d, "退役士兵待安排工作期间", "安置地人民政府", "按照不低于当地最低生活水平的标准，按月发给生活补助费", ""⟩
theorem rule_e2edd1c806f3_23 (e) :
    evaluate check_e2edd1c806f3_23 e = .opposed ↔ Violated check_e2edd1c806f3_23 e :=
  conflict_iff _ _
example : tests check_e2edd1c806f3_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第十四条（节选）　经修理仍达不到标准的，应当予以报废。
分句条件义务
-/
def check_da1a1e9ed21e_14 : Branch := ⟨.d, "经修理仍达不到标准的", "", "予以报废", ""⟩
theorem rule_da1a1e9ed21e_14 (e) :
    evaluate check_da1a1e9ed21e_14 e = .opposed ↔ Violated check_da1a1e9ed21e_14 e :=
  conflict_iff _ _
example : tests check_da1a1e9ed21e_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第二十二条（节选）　农业机械经营者、使用者从事农业机械作业服务时，应当按照约定的作业质量履行义务；
分句条件义务
-/
def check_da1a1e9ed21e_22 : Branch := ⟨.d, "农业机械经营者、使用者从事农业机械作业服务时", "", "按照约定的作业质量履行义务", ""⟩
theorem rule_da1a1e9ed21e_22 (e) :
    evaluate check_da1a1e9ed21e_22 e = .opposed ↔ Violated check_da1a1e9ed21e_22 e :=
  conflict_iff _ _
example : tests check_da1a1e9ed21e_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第三十九条（节选）　农业农村主管部门对检验合格的，应当发给检验合格标志；
分句条件义务
-/
def check_da1a1e9ed21e_39 : Branch := ⟨.d, "农业农村主管部门对检验合格的", "", "发给检验合格标志", ""⟩
theorem rule_da1a1e9ed21e_39 (e) :
    evaluate check_da1a1e9ed21e_39 e = .opposed ↔ Violated check_da1a1e9ed21e_39 e :=
  conflict_iff _ _
example : tests check_da1a1e9ed21e_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第四十七条（节选）　造成损失的，应当承担赔偿责任。
分句条件义务
-/
def check_da1a1e9ed21e_47 : Branch := ⟨.d, "造成损失的", "", "承担赔偿责任", ""⟩
theorem rule_da1a1e9ed21e_47 (e) :
    evaluate check_da1a1e9ed21e_47 e = .opposed ↔ Violated check_da1a1e9ed21e_47 e :=
  conflict_iff _ _
example : tests check_da1a1e9ed21e_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第十四条（节选）　在农用地修建处置、堆存固体废弃物场地的，应当符合国家环境保护标准，并征求当地农业主管部门的意见。
条件下的两项义务
-/
def check_9daca2d18a89_14 : Branch := ⟨.dd, "在农用地修建处置、堆存固体废弃物场地的", "", "符合国家环境保护标准", "征求当地农业主管部门的意见"⟩
theorem rule_9daca2d18a89_14 (e) :
    evaluate check_9daca2d18a89_14 e = .opposed ↔ Violated check_9daca2d18a89_14 e :=
  conflict_iff _ _
example : tests check_9daca2d18a89_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第六条（节选）　任何单位和组织不得违反法律、法规规定向农民专业合作社收取任何费用，不得以其他形式增加农民专业合作社的负担或者通过农民专业合作社变相增加农民的负担。
两项禁止
-/
def check_b3e0c991adfe_6 : Branch := ⟨.bb, "", "任何单位和组织", "违反法律、法规规定向农民专业合作社收取任何费用", "以其他形式增加农民专业合作社的负担或者通过农民专业合作社变相增加农民的负担"⟩
theorem rule_b3e0c991adfe_6 (e) :
    evaluate check_b3e0c991adfe_6 e = .opposed ↔ Violated check_b3e0c991adfe_6 e :=
  conflict_iff _ _
example : tests check_b3e0c991adfe_6 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a1ac4a08c7
原文节选
第十四条（节选）　无依据的，不得向农民收取。
分句条件禁止
-/
def check_56059db365a8_14 : Branch := ⟨.b, "无依据的", "", "向农民收取", ""⟩
theorem rule_56059db365a8_14 (e) :
    evaluate check_56059db365a8_14 e = .opposed ↔ Violated check_56059db365a8_14 e :=
  conflict_iff _ _
example : tests check_56059db365a8_14 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a1ac4a08c7
原文节选
第十七条（节选）　农村中小学校必须严格执行国家和本省有关规定，不得向学生乱收费；
义务与禁止
-/
def check_56059db365a8_17 : Branch := ⟨.db, "", "农村中小学校", "严格执行国家和本省有关规定", "向学生乱收费"⟩
theorem rule_56059db365a8_17 (e) :
    evaluate check_56059db365a8_17 e = .opposed ↔ Violated check_56059db365a8_17 e :=
  conflict_iff _ _
example : tests check_56059db365a8_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd08e63e0b
原文节选
第十八条（节选）　政府投资的农田水利工程竣工后，县级以上人民政府水行政主管部门或者有关部门应当组织竣工验收；
分句条件义务
-/
def check_be3134af0827_18 : Branch := ⟨.d, "政府投资的农田水利工程竣工后", "县级以上人民政府水行政主管部门或者有关部门", "组织竣工验收", ""⟩
theorem rule_be3134af0827_18 (e) :
    evaluate check_be3134af0827_18 e = .opposed ↔ Violated check_be3134af0827_18 e :=
  conflict_iff _ _
example : tests check_be3134af0827_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第四十二条（节选）　任何单位和个人应当积极协助出版行政部门查处出版活动中的违法行为，不得拒绝或者阻碍出版行政部门依法履行职责。
义务与禁止
-/
def check_246ea1019564_42 : Branch := ⟨.db, "", "任何单位和个人", "积极协助出版行政部门查处出版活动中的违法行为", "拒绝或者阻碍出版行政部门依法履行职责"⟩
theorem rule_246ea1019564_42 (e) :
    evaluate check_246ea1019564_42 e = .opposed ↔ Violated check_246ea1019564_42 e :=
  conflict_iff _ _
example : tests check_246ea1019564_42 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文节选
第二十七条（节选）　人力资源和社会保障主管部门在作出行政处罚决定之前，应当告知当事人拟作出的行政处罚内容及事实、理由、依据，并告知当事人依法享有的陈述、申辩、要求听证等权利。
条件下的两项义务
-/
def check_03cd4416a7de_27 : Branch := ⟨.dd, "人力资源和社会保障主管部门在作出行政处罚决定之前", "", "告知当事人拟作出的行政处罚内容及事实、理由、依据", "告知当事人依法享有的陈述、申辩、要求听证等权利"⟩
theorem rule_03cd4416a7de_27 (e) :
    evaluate check_03cd4416a7de_27 e = .opposed ↔ Violated check_03cd4416a7de_27 e :=
  conflict_iff _ _
example : tests check_03cd4416a7de_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第十七条（节选）　不能或者不宜向患者说明的，应当向患者的近亲属说明，并取得其明确同意。
条件下的两项义务
-/
def check_6bc161365c4e_17 : Branch := ⟨.dd, "不能或者不宜向患者说明的", "", "向患者的近亲属说明", "取得其明确同意"⟩
theorem rule_6bc161365c4e_17 (e) :
    evaluate check_6bc161365c4e_17 e = .opposed ↔ Violated check_6bc161365c4e_17 e :=
  conflict_iff _ _
example : tests check_6bc161365c4e_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第二十三条（节选）　卫生健康主管部门受理投诉后，应当依照规定处理，并将处理结果及时告知投诉人。
条件下的两项义务
-/
def check_6bc161365c4e_23 : Branch := ⟨.dd, "卫生健康主管部门受理投诉后", "", "依照规定处理", "将处理结果及时告知投诉人"⟩
theorem rule_6bc161365c4e_23 (e) :
    evaluate check_6bc161365c4e_23 e = .opposed ↔ Violated check_6bc161365c4e_23 e :=
  conflict_iff _ _
example : tests check_6bc161365c4e_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第四十三条（节选）　申请医疗损害鉴定的，鉴定机构应当指派经司法行政部门登记并在临床工作的相关专业医学人员进行鉴定；
分句条件义务
-/
def check_6bc161365c4e_43 : Branch := ⟨.d, "申请医疗损害鉴定的", "鉴定机构", "指派经司法行政部门登记并在临床工作的相关专业医学人员进行鉴定", ""⟩
theorem rule_6bc161365c4e_43 (e) :
    evaluate check_6bc161365c4e_43 e = .opposed ↔ Violated check_6bc161365c4e_43 e :=
  conflict_iff _ _
example : tests check_6bc161365c4e_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文节选
第二十三条（节选）　需要两个以上单位分别办理的，各有关承办单位应当依照各自的职责办理，并分别书面答复代表。
条件下的两项义务
-/
def check_69e05ddb7c53_23 : Branch := ⟨.dd, "需要两个以上单位分别办理的", "各有关承办单位", "依照各自的职责办理", "分别书面答复代表"⟩
theorem rule_69e05ddb7c53_23 (e) :
    evaluate check_69e05ddb7c53_23 e = .opposed ↔ Violated check_69e05ddb7c53_23 e :=
  conflict_iff _ _
example : tests check_69e05ddb7c53_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文节选
第二十七条（节选）　代表收到承办单位办理代表建议、批评和意见答复后，应当客观公正地对办理态度和办理答复作出评价，并及时反馈本级人民代表大会常务委员会代表工作机构和承办单位。
条件下的两项义务
-/
def check_69e05ddb7c53_27 : Branch := ⟨.dd, "代表收到承办单位办理代表建议、批评和意见答复后", "", "客观公正地对办理态度和办理答复作出评价", "及时反馈本级人民代表大会常务委员会代表工作机构和承办单位"⟩
theorem rule_69e05ddb7c53_27 (e) :
    evaluate check_69e05ddb7c53_27 e = .opposed ↔ Violated check_69e05ddb7c53_27 e :=
  conflict_iff _ _
example : tests check_69e05ddb7c53_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文节选
第二十九条（节选）　承办单位在代表建议、批评和意见全部办结后，应当及时书面向交办的人民代表大会常务委员会代表工作机构综合报告办理情况；
分句条件义务
-/
def check_69e05ddb7c53_29 : Branch := ⟨.d, "承办单位在代表建议、批评和意见全部办结后", "", "及时书面向交办的人民代表大会常务委员会代表工作机构综合报告办理情况", ""⟩
theorem rule_69e05ddb7c53_29 (e) :
    evaluate check_69e05ddb7c53_29 e = .opposed ↔ Violated check_69e05ddb7c53_29 e :=
  conflict_iff _ _
example : tests check_69e05ddb7c53_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省反窃电办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9989e3407dd
原文节选
第九条（节选）　经查证举报属实的，应当给予奖励。
分句条件义务
-/
def check_d0bce740ef96_9 : Branch := ⟨.d, "经查证举报属实的", "", "给予奖励", ""⟩
theorem rule_d0bce740ef96_9 (e) :
    evaluate check_d0bce740ef96_9 e = .opposed ↔ Violated check_d0bce740ef96_9 e :=
  conflict_iff _ _
example : tests check_d0bce740ef96_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省反窃电办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9989e3407dd
原文节选
第十四条（节选）　电力用户对供电企业用电安全检查人员检查发现的窃电嫌疑和窃电量没有异议的，应当根据供用电合同约定和国家有关供电营业的规定，按所窃电量补交电费和承担违约使用电费。
分句条件义务
-/
def check_d0bce740ef96_14 : Branch := ⟨.d, "电力用户对供电企业用电安全检查人员检查发现的窃电嫌疑和窃电量没有异议的", "", "根据供用电合同约定和国家有关供电营业的规定，按所窃电量补交电费和承担违约使用电费", ""⟩
theorem rule_d0bce740ef96_14 (e) :
    evaluate check_d0bce740ef96_14 e = .opposed ↔ Violated check_d0bce740ef96_14 e :=
  conflict_iff _ _
example : tests check_d0bce740ef96_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省反窃电办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9989e3407dd
原文节选
第十六条（节选）　被中断供电的窃电者停止窃电行为和承担窃电责任后，供电企业应当在二十四小时内恢复供电；
分句条件义务
-/
def check_d0bce740ef96_16 : Branch := ⟨.d, "被中断供电的窃电者停止窃电行为和承担窃电责任后", "供电企业", "在二十四小时内恢复供电", ""⟩
theorem rule_d0bce740ef96_16 (e) :
    evaluate check_d0bce740ef96_16 e = .opposed ↔ Violated check_d0bce740ef96_16 e :=
  conflict_iff _ _
example : tests check_d0bce740ef96_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省反窃电办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9989e3407dd
原文节选
第三十三条（节选）　电力主管部门对窃电行为认定错误的，应当向当事人赔礼道歉，为其恢复名誉；
分句条件义务
-/
def check_d0bce740ef96_33 : Branch := ⟨.d, "电力主管部门对窃电行为认定错误的", "", "向当事人赔礼道歉，为其恢复名誉", ""⟩
theorem rule_d0bce740ef96_33 (e) :
    evaluate check_d0bce740ef96_33 e = .opposed ↔ Violated check_d0bce740ef96_33 e :=
  conflict_iff _ _
example : tests check_d0bce740ef96_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第二十九条（节选）　向公安机关、行业主管部门、村（居）民委员会等机关、组织举报的，相关机关、组织应当立即移送国家安全机关处理。
分句条件义务
-/
def check_a2d805f53855_29 : Branch := ⟨.d, "向公安机关、行业主管部门、村（居）民委员会等机关、组织举报的", "相关机关、组织", "立即移送国家安全机关处理", ""⟩
theorem rule_a2d805f53855_29 (e) :
    evaluate check_a2d805f53855_29 e = .opposed ↔ Violated check_a2d805f53855_29 e :=
  conflict_iff _ _
example : tests check_a2d805f53855_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省发展个体私营经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e5dd32c9c
原文节选
第二十六条（节选）　任何单位和个人不得违法要求个体工商户、私营企业提供财力、物力、人力，不得借评比、评优、达标等活动向个体工商户、私营企业收费或者变相收费。
两项禁止
-/
def check_68b5880eb965_26 : Branch := ⟨.bb, "", "任何单位和个人", "违法要求个体工商户、私营企业提供财力、物力、人力", "借评比、评优、达标等活动向个体工商户、私营企业收费或者变相收费"⟩
theorem rule_68b5880eb965_26 (e) :
    evaluate check_68b5880eb965_26 e = .opposed ↔ Violated check_68b5880eb965_26 e :=
  conflict_iff _ _
example : tests check_68b5880eb965_26 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999beed0875
原文节选
第十条（节选）　经鉴定属于名木和一级保护古树的，应当报省和设区的市人民政府绿化委员会备案；
分句条件义务
-/
def check_eebe8a9883e1_10 : Branch := ⟨.d, "经鉴定属于名木和一级保护古树的", "", "报省和设区的市人民政府绿化委员会备案", ""⟩
theorem rule_eebe8a9883e1_10 (e) :
    evaluate check_eebe8a9883e1_10 e = .opposed ↔ Violated check_eebe8a9883e1_10 e :=
  conflict_iff _ _
example : tests check_eebe8a9883e1_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第四十四条（节选）　鉴定机构应当向委托人、诉讼当事人公开收费项目、收费标准，不得超标准收费、擅自扩大收费范围、分解收费项目、重复收费。
义务与禁止
-/
def check_f31bf9506cb9_44 : Branch := ⟨.db, "", "鉴定机构", "向委托人、诉讼当事人公开收费项目、收费标准", "超标准收费、擅自扩大收费范围、分解收费项目、重复收费"⟩
theorem rule_f31bf9506cb9_44 (e) :
    evaluate check_f31bf9506cb9_44 e = .opposed ↔ Violated check_f31bf9506cb9_44 e :=
  conflict_iff _ _
example : tests check_f31bf9506cb9_44 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128071ad848de
原文节选
第十五条（节选）　经常务委员会会议审议认为应予撤销的，应当作出撤销的决定，并向社会公布。
条件下的两项义务
-/
def check_19dd859fe38f_15 : Branch := ⟨.dd, "经常务委员会会议审议认为应予撤销的", "", "作出撤销的决定", "向社会公布"⟩
theorem rule_19dd859fe38f_15 (e) :
    evaluate check_19dd859fe38f_15 e = .opposed ↔ Violated check_19dd859fe38f_15 e :=
  conflict_iff _ _
example : tests check_19dd859fe38f_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee26c52df2
原文节选
第七条（节选）　不提请审议的，应当向常务委员会会议报告或者向提案人说明。
分句条件义务
-/
def check_fb2e093ab1c9_7 : Branch := ⟨.d, "不提请审议的", "", "向常务委员会会议报告或者向提案人说明", ""⟩
theorem rule_fb2e093ab1c9_7 (e) :
    evaluate check_fb2e093ab1c9_7 e = .opposed ↔ Violated check_fb2e093ab1c9_7 e :=
  conflict_iff _ _
example : tests check_fb2e093ab1c9_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286de72c2c2d
原文节选
第六条（节选）　在制定旧城改造方案时，应当按照城市总体规划的要求，预留市场的场地。
分句条件义务
-/
def check_7380a93e5b7d_6 : Branch := ⟨.d, "在制定旧城改造方案时", "", "按照城市总体规划的要求，预留市场的场地", ""⟩
theorem rule_7380a93e5b7d_6 (e) :
    evaluate check_7380a93e5b7d_6 e = .opposed ↔ Violated check_7380a93e5b7d_6 e :=
  conflict_iff _ _
example : tests check_7380a93e5b7d_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286de72c2c2d
原文节选
第十九条（节选）　执法人员在市场依法执行公务时，应当出示法定执法证件；
分句条件义务
-/
def check_7380a93e5b7d_19 : Branch := ⟨.d, "执法人员在市场依法执行公务时", "", "出示法定执法证件", ""⟩
theorem rule_7380a93e5b7d_19 (e) :
    evaluate check_7380a93e5b7d_19 e = .opposed ↔ Violated check_7380a93e5b7d_19 e :=
  conflict_iff _ _
example : tests check_7380a93e5b7d_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第三十条（节选）　发生地质灾害后，县级以上人民政府应当根据实际情况启动相应的突发地质灾害应急预案，组织做好应急处置与救援工作。
分句条件义务
-/
def check_7ae6630cecfb_30 : Branch := ⟨.d, "发生地质灾害后", "县级以上人民政府", "根据实际情况启动相应的突发地质灾害应急预案，组织做好应急处置与救援工作", ""⟩
theorem rule_7ae6630cecfb_30 (e) :
    evaluate check_7ae6630cecfb_30 e = .opposed ↔ Violated check_7ae6630cecfb_30 e :=
  conflict_iff _ _
example : tests check_7ae6630cecfb_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第三十四条（节选）　需要灾后异地重建的，应当对新址进行地质灾害危险性调查评估，避免地质灾害隐患。
分句条件义务
-/
def check_7ae6630cecfb_34 : Branch := ⟨.d, "需要灾后异地重建的", "", "对新址进行地质灾害危险性调查评估，避免地质灾害隐患", ""⟩
theorem rule_7ae6630cecfb_34 (e) :
    evaluate check_7ae6630cecfb_34 e = .opposed ↔ Violated check_7ae6630cecfb_34 e :=
  conflict_iff _ _
example : tests check_7ae6630cecfb_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第十九条（节选）　城市、县人民政府在编制城市总体规划、县人民政府所在地镇的总体规划前，应当制定总体规划纲要，并报省人民政府城乡规划主管部门审查。
条件下的两项义务
-/
def check_e1b3cf9d3cad_19 : Branch := ⟨.dd, "城市、县人民政府在编制城市总体规划、县人民政府所在地镇的总体规划前", "", "制定总体规划纲要", "报省人民政府城乡规划主管部门审查"⟩
theorem rule_e1b3cf9d3cad_19 (e) :
    evaluate check_e1b3cf9d3cad_19 e = .opposed ↔ Violated check_e1b3cf9d3cad_19 e :=
  conflict_iff _ _
example : tests check_e1b3cf9d3cad_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第四十二条（节选）　建设单位应当按照规划条件进行建设，不得擅自变更用地性质、容积率等规划条件。
义务与禁止
-/
def check_e1b3cf9d3cad_42 : Branch := ⟨.db, "", "建设单位", "按照规划条件进行建设", "擅自变更用地性质、容积率等规划条件"⟩
theorem rule_e1b3cf9d3cad_42 (e) :
    evaluate check_e1b3cf9d3cad_42 e = .opposed ↔ Violated check_e1b3cf9d3cad_42 e :=
  conflict_iff _ _
example : tests check_e1b3cf9d3cad_42 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第四十六条（节选）　因修改给利害关系人合法权益造成损失的，应当依法给予补偿。
分句条件义务
-/
def check_e1b3cf9d3cad_46 : Branch := ⟨.d, "因修改给利害关系人合法权益造成损失的", "", "依法给予补偿", ""⟩
theorem rule_e1b3cf9d3cad_46 (e) :
    evaluate check_e1b3cf9d3cad_46 e = .opposed ↔ Violated check_e1b3cf9d3cad_46 e :=
  conflict_iff _ _
example : tests check_e1b3cf9d3cad_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第六十六条（节选）　被监督检查的单位和人员应当予以配合，不得妨碍和阻挠依法进行的监督检查活动。
义务与禁止
-/
def check_e1b3cf9d3cad_66 : Branch := ⟨.db, "", "被监督检查的单位和人员", "予以配合", "妨碍和阻挠依法进行的监督检查活动"⟩
theorem rule_e1b3cf9d3cad_66 (e) :
    evaluate check_e1b3cf9d3cad_66 e = .opposed ↔ Violated check_e1b3cf9d3cad_66 e :=
  conflict_iff _ _
example : tests check_e1b3cf9d3cad_66 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第六十七条（节选）　在乡、村庄规划区内的，乡、镇人民政府应当依法查处；
分句条件义务
-/
def check_e1b3cf9d3cad_67 : Branch := ⟨.d, "在乡、村庄规划区内的", "乡、镇人民政府", "依法查处", ""⟩
theorem rule_e1b3cf9d3cad_67 (e) :
    evaluate check_e1b3cf9d3cad_67 e = .opposed ↔ Violated check_e1b3cf9d3cad_67 e :=
  conflict_iff _ _
example : tests check_e1b3cf9d3cad_67 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文节选
第二十八条（节选）　实行限价销售的，房地产开发企业应当在销售前，向市、县人民政府价格部门申报核定。
分句条件义务
-/
def check_8f8537c30b88_28 : Branch := ⟨.d, "实行限价销售的", "房地产开发企业", "在销售前，向市、县人民政府价格部门申报核定", ""⟩
theorem rule_8f8537c30b88_28 (e) :
    evaluate check_8f8537c30b88_28 e = .opposed ↔ Violated check_8f8537c30b88_28 e :=
  conflict_iff _ _
example : tests check_8f8537c30b88_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第四十条（节选）　对违反法律法规规定的，应当按照有关规定处理；
分句条件义务
-/
def check_17ff11528cde_40 : Branch := ⟨.d, "对违反法律法规规定的", "", "按照有关规定处理", ""⟩
theorem rule_17ff11528cde_40 (e) :
    evaluate check_17ff11528cde_40 e = .opposed ↔ Violated check_17ff11528cde_40 e :=
  conflict_iff _ _
example : tests check_17ff11528cde_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第二十七条（节选）　超过三个月的，应当进行临时绿化、透水铺装或者遮盖。
分句条件义务
-/
def check_22c0a992b1de_27 : Branch := ⟨.d, "超过三个月的", "", "进行临时绿化、透水铺装或者遮盖", ""⟩
theorem rule_22c0a992b1de_27 (e) :
    evaluate check_22c0a992b1de_27 e = .opposed ↔ Violated check_22c0a992b1de_27 e :=
  conflict_iff _ _
example : tests check_22c0a992b1de_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第三十一条（节选）　在场地内堆存的，应当有效覆盖。
分句条件义务
-/
def check_22c0a992b1de_31 : Branch := ⟨.d, "在场地内堆存的", "", "有效覆盖", ""⟩
theorem rule_22c0a992b1de_31 (e) :
    evaluate check_22c0a992b1de_31 e = .opposed ↔ Violated check_22c0a992b1de_31 e :=
  conflict_iff _ _
example : tests check_22c0a992b1de_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第三十二条（节选）　运输垃圾、渣土、砂石、土方、灰浆等散装、流体物料的，应当使用符合条件的车辆，并安装卫星定位系统。
条件下的两项义务
-/
def check_22c0a992b1de_32 : Branch := ⟨.dd, "运输垃圾、渣土、砂石、土方、灰浆等散装、流体物料的", "", "使用符合条件的车辆", "安装卫星定位系统"⟩
theorem rule_22c0a992b1de_32 (e) :
    evaluate check_22c0a992b1de_32 e = .opposed ↔ Violated check_22c0a992b1de_32 e :=
  conflict_iff _ _
example : tests check_22c0a992b1de_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第十二条（节选）　将校舍、场地以及其他教育教学和生活设施设备用于其他用途的，不得影响学校教育教学秩序和危害学生人身安全。
分句条件禁止
-/
def check_16bc05201aec_12 : Branch := ⟨.b, "将校舍、场地以及其他教育教学和生活设施设备用于其他用途的", "", "影响学校教育教学秩序和危害学生人身安全", ""⟩
theorem rule_16bc05201aec_12 (e) :
    evaluate check_16bc05201aec_12 e = .opposed ↔ Violated check_16bc05201aec_12 e :=
  conflict_iff _ _
example : tests check_16bc05201aec_12 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第五十四条（节选）　学校教职工对学生人身伤害事故负有责任的，教育主管部门或者其他有关部门、学校应当给予批评教育或者处分；
分句条件义务
-/
def check_16bc05201aec_54 : Branch := ⟨.d, "学校教职工对学生人身伤害事故负有责任的", "教育主管部门或者其他有关部门、学校", "给予批评教育或者处分", ""⟩
theorem rule_16bc05201aec_54 (e) :
    evaluate check_16bc05201aec_54 e = .opposed ↔ Violated check_16bc05201aec_54 e :=
  conflict_iff _ _
example : tests check_16bc05201aec_54 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第二十四条（节选）　餐饮等行业的生产经营单位使用燃气的，应当安装可燃气体报警装置，并保障其正常使用。
条件下的两项义务
-/
def check_3dc590c7f321_24 : Branch := ⟨.dd, "餐饮等行业的生产经营单位使用燃气的", "", "安装可燃气体报警装置", "保障其正常使用"⟩
theorem rule_3dc590c7f321_24 (e) :
    evaluate check_3dc590c7f321_24 e = .opposed ↔ Violated check_3dc590c7f321_24 e :=
  conflict_iff _ _
example : tests check_3dc590c7f321_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第二十六条（节选）　发现事故隐患的，应当及时予以消除。
分句条件义务
-/
def check_3dc590c7f321_26 : Branch := ⟨.d, "发现事故隐患的", "", "及时予以消除", ""⟩
theorem rule_3dc590c7f321_26 (e) :
    evaluate check_3dc590c7f321_26 e = .opposed ↔ Violated check_3dc590c7f321_26 e :=
  conflict_iff _ _
example : tests check_3dc590c7f321_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第二十七条（节选）　任何单位和个人不得改变建设工程的合理工期，不得降低安全标准。
两项禁止
-/
def check_3dc590c7f321_27 : Branch := ⟨.bb, "", "任何单位和个人", "改变建设工程的合理工期", "降低安全标准"⟩
theorem rule_3dc590c7f321_27 (e) :
    evaluate check_3dc590c7f321_27 e = .opposed ↔ Violated check_3dc590c7f321_27 e :=
  conflict_iff _ _
example : tests check_3dc590c7f321_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第二十四条（节选）　宗教团体依照本宗教的规定取消宗教教职人员身份的，应当收回其宗教教职人员证书，并到原备案部门办理注销备案手续。
条件下的两项义务
-/
def check_6d7e5fd787dc_24 : Branch := ⟨.dd, "宗教团体依照本宗教的规定取消宗教教职人员身份的", "", "收回其宗教教职人员证书", "到原备案部门办理注销备案手续"⟩
theorem rule_6d7e5fd787dc_24 (e) :
    evaluate check_6d7e5fd787dc_24 e = .opposed ↔ Violated check_6d7e5fd787dc_24 e :=
  conflict_iff _ _
example : tests check_6d7e5fd787dc_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第二十七条（节选）　任何组织或者个人不得侵占、哄抢、私分、损毁或者非法查封、扣押、冻结、没收、处分宗教团体、宗教活动场所的合法财产，不得损毁宗教团体、宗教活动场所占有、使用的文物。
两项禁止
-/
def check_6d7e5fd787dc_27 : Branch := ⟨.bb, "", "任何组织或者个人", "侵占、哄抢、私分、损毁或者非法查封、扣押、冻结、没收、处分宗教团体、宗教活动场所的合法财产", "损毁宗教团体、宗教活动场所占有、使用的文物"⟩
theorem rule_6d7e5fd787dc_27 (e) :
    evaluate check_6d7e5fd787dc_27 e = .opposed ↔ Violated check_6d7e5fd787dc_27 e :=
  conflict_iff _ _
example : tests check_6d7e5fd787dc_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第二十一条（节选）　确需改造、拆除、封填的，必须报经县级以上人民政府人民防空主管部门批准。
分句条件义务
-/
def check_313f0374b5f5_21 : Branch := ⟨.d, "确需改造、拆除、封填的", "", "报经县级以上人民政府人民防空主管部门批准", ""⟩
theorem rule_313f0374b5f5_21 (e) :
    evaluate check_313f0374b5f5_21 e = .opposed ↔ Violated check_313f0374b5f5_21 e :=
  conflict_iff _ _
example : tests check_313f0374b5f5_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第三十四条（节选）　不能无偿划拨的，应当将其征地费用纳入工程建设预算。
分句条件义务
-/
def check_313f0374b5f5_34 : Branch := ⟨.d, "不能无偿划拨的", "", "将其征地费用纳入工程建设预算", ""⟩
theorem rule_313f0374b5f5_34 (e) :
    evaluate check_313f0374b5f5_34 e = .opposed ↔ Violated check_313f0374b5f5_34 e :=
  conflict_iff _ _
example : tests check_313f0374b5f5_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7bc22312a4
原文节选
第十三条（节选）　任何单位和个人不得伪造、变造会计凭证、会计账簿及其他会计资料，不得提供虚假的财务会计报告。
两项禁止
-/
def check_306f0468118d_13 : Branch := ⟨.bb, "", "任何单位和个人", "伪造、变造会计凭证、会计账簿及其他会计资料", "提供虚假的财务会计报告"⟩
theorem rule_306f0468118d_13 (e) :
    evaluate check_306f0468118d_13 e = .opposed ↔ Violated check_306f0468118d_13 e :=
  conflict_iff _ _
example : tests check_306f0468118d_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7bc22312a4
原文节选
第十九条（节选）　财政部门和其他有关监督检查部门依法实施监督检查时，单位应当如实提供会计凭证、会计账簿、财务会计报告和其他会计资料以及有关情况，不得拒绝、隐匿、谎报。
条件下的义务与禁止
-/
def check_306f0468118d_19 : Branch := ⟨.db, "财政部门和其他有关监督检查部门依法实施监督检查时", "单位", "如实提供会计凭证、会计账簿、财务会计报告和其他会计资料以及有关情况", "拒绝、隐匿、谎报"⟩
theorem rule_306f0468118d_19 (e) :
    evaluate check_306f0468118d_19 e = .opposed ↔ Violated check_306f0468118d_19 e :=
  conflict_iff _ _
example : tests check_306f0468118d_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第三十七条（节选）　代表应当正确处理从事个人职业活动与执行代表职务的关系，不得利用执行代表职务干涉具体司法案件或者招标投标等经济活动牟取个人利益。
义务与禁止
-/
def check_edbfb52739d6_37 : Branch := ⟨.db, "", "代表", "正确处理从事个人职业活动与执行代表职务的关系", "利用执行代表职务干涉具体司法案件或者招标投标等经济活动牟取个人利益"⟩
theorem rule_edbfb52739d6_37 (e) :
    evaluate check_edbfb52739d6_37 e = .opposed ↔ Violated check_edbfb52739d6_37 e :=
  conflict_iff _ _
example : tests check_edbfb52739d6_37 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第十二条（节选）　由村民小组或者村集体经济组织发包的，应当向村民委员会报送一份。
分句条件义务
-/
def check_e091b4510f99_12 : Branch := ⟨.d, "由村民小组或者村集体经济组织发包的", "", "向村民委员会报送一份", ""⟩
theorem rule_e091b4510f99_12 (e) :
    evaluate check_e091b4510f99_12 e = .opposed ↔ Violated check_e091b4510f99_12 e :=
  conflict_iff _ _
example : tests check_e091b4510f99_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eaad349206ba
原文节选
第十条（节选）　台湾青年来本省就业创业的，县级以上人民政府及其有关部门应当提供政策咨询、法律服务、就业创业指导、教育培训等公共就业创业服务，并按照有关规定提供项目推介、创业孵化、融资、人才、生产经营场所等支持。
条件下的两项义务
-/
def check_287fae14f6aa_10 : Branch := ⟨.dd, "台湾青年来本省就业创业的", "县级以上人民政府及其有关部门", "提供政策咨询、法律服务、就业创业指导、教育培训等公共就业创业服务", "按照有关规定提供项目推介、创业孵化、融资、人才、生产经营场所等支持"⟩
theorem rule_287fae14f6aa_10 (e) :
    evaluate check_287fae14f6aa_10 e = .opposed ↔ Violated check_287fae14f6aa_10 e :=
  conflict_iff _ _
example : tests check_287fae14f6aa_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第十七条（节选）　没有条件开垦的或者开垦的耕地不符合要求的，应当按照规定缴纳耕地开垦费，专款用于开垦新的耕地。
分句条件义务
-/
def check_a99591739121_17 : Branch := ⟨.d, "没有条件开垦的或者开垦的耕地不符合要求的", "", "按照规定缴纳耕地开垦费，专款用于开垦新的耕地", ""⟩
theorem rule_a99591739121_17 (e) :
    evaluate check_a99591739121_17 e = .opposed ↔ Violated check_a99591739121_17 e :=
  conflict_iff _ _
example : tests check_a99591739121_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第二十六条（节选）　建设占用土地涉及农用地转为建设用地的，应当依法办理农用地转用审批手续；
分句条件义务
-/
def check_a99591739121_26 : Branch := ⟨.d, "建设占用土地涉及农用地转为建设用地的", "", "依法办理农用地转用审批手续", ""⟩
theorem rule_a99591739121_26 (e) :
    evaluate check_a99591739121_26 e = .opposed ↔ Violated check_a99591739121_26 e :=
  conflict_iff _ _
example : tests check_a99591739121_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884
原文节选
第十四条（节选）　遇得票数相等不能确定当选人时，应当就票数相等的候选人重新投票。
分句条件义务
-/
def check_cd1eb8dfc463_14 : Branch := ⟨.d, "遇得票数相等不能确定当选人时", "", "就票数相等的候选人重新投票", ""⟩
theorem rule_cd1eb8dfc463_14 (e) :
    evaluate check_cd1eb8dfc463_14 e = .opposed ↔ Violated check_cd1eb8dfc463_14 e :=
  conflict_iff _ _
example : tests check_cd1eb8dfc463_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第十九条（节选）　对于已经产生心理健康问题的，应当及时与监护人联系并采取有效措施。
分句条件义务
-/
def check_59500a935225_19 : Branch := ⟨.d, "对于已经产生心理健康问题的", "", "及时与监护人联系并采取有效措施", ""⟩
theorem rule_59500a935225_19 (e) :
    evaluate check_59500a935225_19 e = .opposed ↔ Violated check_59500a935225_19 e :=
  conflict_iff _ _
example : tests check_59500a935225_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第四十一条（节选）　企业、事业单位和机关逾期未交或者少交工会经费或者筹备金的，所在地政府及其有关部门应当支持工会及时催缴，并按欠交金额每日千分之五加收滞纳金。
条件下的两项义务
-/
def check_3d0fd4af6e80_41 : Branch := ⟨.dd, "企业、事业单位和机关逾期未交或者少交工会经费或者筹备金的", "所在地政府及其有关部门", "支持工会及时催缴", "按欠交金额每日千分之五加收滞纳金"⟩
theorem rule_3d0fd4af6e80_41 (e) :
    evaluate check_3d0fd4af6e80_41 e = .opposed ↔ Violated check_3d0fd4af6e80_41 e :=
  conflict_iff _ _
example : tests check_3d0fd4af6e80_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866ff2525c2
原文节选
第八条（节选）　安置归侨的农场与其他组织或者个人因土地等自然资源权属发生纠纷时，当地人民政府和有关部门应当依照有关法律、法规的规定，做好协商调解工作。
分句条件义务
-/
def check_4fac66943432_8 : Branch := ⟨.d, "安置归侨的农场与其他组织或者个人因土地等自然资源权属发生纠纷时", "当地人民政府和有关部门", "依照有关法律、法规的规定，做好协商调解工作", ""⟩
theorem rule_4fac66943432_8 (e) :
    evaluate check_4fac66943432_8 e = .opposed ↔ Violated check_4fac66943432_8 e :=
  conflict_iff _ _
example : tests check_4fac66943432_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第四十四条（节选）　利用财政资金向慈善组织购买服务的，应当以扶贫济困类项目为重点，引导慈善服务与贫困群众的需求对接。
分句条件义务
-/
def check_b7594f51f245_44 : Branch := ⟨.d, "利用财政资金向慈善组织购买服务的", "", "以扶贫济困类项目为重点，引导慈善服务与贫困群众的需求对接", ""⟩
theorem rule_b7594f51f245_44 (e) :
    evaluate check_b7594f51f245_44 e = .opposed ↔ Violated check_b7594f51f245_44 e :=
  conflict_iff _ _
example : tests check_b7594f51f245_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第二十条（节选）　招标人不得对招标代理机构提出不符合招标投标法律、法规规定的要求，不得与招标代理机构相互串通损害国家利益、社会公共利益和他人合法权益。
两项禁止
-/
def check_db8c38cd5f79_20 : Branch := ⟨.bb, "", "招标人", "对招标代理机构提出不符合招标投标法律、法规规定的要求", "与招标代理机构相互串通损害国家利益、社会公共利益和他人合法权益"⟩
theorem rule_db8c38cd5f79_20 (e) :
    evaluate check_db8c38cd5f79_20 e = .opposed ↔ Violated check_db8c38cd5f79_20 e :=
  conflict_iff _ _
example : tests check_db8c38cd5f79_20 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第二十四条（节选）　招标人应当遵守有关保密的规定，不得泄露投标人的商业秘密或者有可能影响公平竞争的有关招标投标的其他情况。
义务与禁止
-/
def check_db8c38cd5f79_24 : Branch := ⟨.db, "", "招标人", "遵守有关保密的规定", "泄露投标人的商业秘密或者有可能影响公平竞争的有关招标投标的其他情况"⟩
theorem rule_db8c38cd5f79_24 (e) :
    evaluate check_db8c38cd5f79_24 e = .opposed ↔ Violated check_db8c38cd5f79_24 e :=
  conflict_iff _ _
example : tests check_db8c38cd5f79_24 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第三十二条（节选）　从本省抽取评标专家的，评标委员会应当在评标前二十四小时内组建；
分句条件义务
-/
def check_db8c38cd5f79_32 : Branch := ⟨.d, "从本省抽取评标专家的", "评标委员会", "在评标前二十四小时内组建", ""⟩
theorem rule_db8c38cd5f79_32 (e) :
    evaluate check_db8c38cd5f79_32 e = .opposed ↔ Violated check_db8c38cd5f79_32 e :=
  conflict_iff _ _
example : tests check_db8c38cd5f79_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ebfae1df2
原文节选
第二十四条（节选）　解聘、辞退教师或者给教师行政处分前，应当听取所在学校或者其他教育机构工会的意见。
分句条件义务
-/
def check_653be1cb680f_24 : Branch := ⟨.d, "解聘、辞退教师或者给教师行政处分前", "", "听取所在学校或者其他教育机构工会的意见", ""⟩
theorem rule_653be1cb680f_24 (e) :
    evaluate check_653be1cb680f_24 e = .opposed ↔ Violated check_653be1cb680f_24 e :=
  conflict_iff _ _
example : tests check_653be1cb680f_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文节选
第十三条（节选）　确需修改的，应当按照规划编制程序报原批准机关批准。
分句条件义务
-/
def check_9635c3aa9001_13 : Branch := ⟨.d, "确需修改的", "", "按照规划编制程序报原批准机关批准", ""⟩
theorem rule_9635c3aa9001_13 (e) :
    evaluate check_9635c3aa9001_13 e = .opposed ↔ Violated check_9635c3aa9001_13 e :=
  conflict_iff _ _
example : tests check_9635c3aa9001_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文节选
第十四条（节选）　有关规划在报请审批前，应当征求本级人民政府水行政主管部门的意见。
分句条件义务
-/
def check_9635c3aa9001_14 : Branch := ⟨.d, "有关规划在报请审批前", "", "征求本级人民政府水行政主管部门的意见", ""⟩
theorem rule_9635c3aa9001_14 (e) :
    evaluate check_9635c3aa9001_14 e = .opposed ↔ Violated check_9635c3aa9001_14 e :=
  conflict_iff _ _
example : tests check_9635c3aa9001_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文节选
第三十条（节选）　已经在二十五度以上的陡坡地上开垦种植农作物的，应当按照国家有关规定退耕，植树种草。
分句条件义务
-/
def check_9635c3aa9001_30 : Branch := ⟨.d, "已经在二十五度以上的陡坡地上开垦种植农作物的", "", "按照国家有关规定退耕，植树种草", ""⟩
theorem rule_9635c3aa9001_30 (e) :
    evaluate check_9635c3aa9001_30 e = .opposed ↔ Violated check_9635c3aa9001_30 e :=
  conflict_iff _ _
example : tests check_9635c3aa9001_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第五条（节选）　在制定行业规则和标准时，应当体现对消费者合法权益的保护。
分句条件义务
-/
def check_35382b1984c0_5 : Branch := ⟨.d, "在制定行业规则和标准时", "", "体现对消费者合法权益的保护", ""⟩
theorem rule_35382b1984c0_5 (e) :
    evaluate check_35382b1984c0_5 e = .opposed ↔ Violated check_35382b1984c0_5 e :=
  conflict_iff _ _
example : tests check_35382b1984c0_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第八条（节选）　没有强制性标准的，应当符合社会普遍公认的安全、卫生、环保要求。
分句条件义务
-/
def check_35382b1984c0_8 : Branch := ⟨.d, "没有强制性标准的", "", "符合社会普遍公认的安全、卫生、环保要求", ""⟩
theorem rule_35382b1984c0_8 (e) :
    evaluate check_35382b1984c0_8 e = .opposed ↔ Violated check_35382b1984c0_8 e :=
  conflict_iff _ _
example : tests check_35382b1984c0_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第二十七条（节选）　因不符合质量安全和卫生要求给消费者的健康造成损害的，应当依法赔偿损失。
分句条件义务
-/
def check_35382b1984c0_27 : Branch := ⟨.d, "因不符合质量安全和卫生要求给消费者的健康造成损害的", "", "依法赔偿损失", ""⟩
theorem rule_35382b1984c0_27 (e) :
    evaluate check_35382b1984c0_27 e = .opposed ↔ Violated check_35382b1984c0_27 e :=
  conflict_iff _ _
example : tests check_35382b1984c0_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第四十五条（节选）　本省国家机关制定有关消费者合法权益保护的地方性法规、规章、规范性文件或者地方标准时，应当听取消费者和消费者权益保护委员会等消费者组织的意见；
分句条件义务
-/
def check_35382b1984c0_45 : Branch := ⟨.d, "本省国家机关制定有关消费者合法权益保护的地方性法规、规章、规范性文件或者地方标准时", "", "听取消费者和消费者权益保护委员会等消费者组织的意见", ""⟩
theorem rule_35382b1984c0_45 (e) :
    evaluate check_35382b1984c0_45 e = .opposed ↔ Violated check_35382b1984c0_45 e :=
  conflict_iff _ _
example : tests check_35382b1984c0_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第五十七条（节选）　消费者权益保护委员会和其他消费者组织不得从事商品经营和营利性服务，不得以收取费用或者其他牟取利益的方式向消费者推荐商品和服务。
两项禁止
-/
def check_35382b1984c0_57 : Branch := ⟨.bb, "", "消费者权益保护委员会和其他消费者组织", "从事商品经营和营利性服务", "以收取费用或者其他牟取利益的方式向消费者推荐商品和服务"⟩
theorem rule_35382b1984c0_57 (e) :
    evaluate check_35382b1984c0_57 e = .opposed ↔ Violated check_35382b1984c0_57 e :=
  conflict_iff _ _
example : tests check_35382b1984c0_57 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第六十条（节选）　网络交易平台提供者作出更有利于消费者的承诺的，应当履行承诺。
分句条件义务
-/
def check_35382b1984c0_60 : Branch := ⟨.d, "网络交易平台提供者作出更有利于消费者的承诺的", "", "履行承诺", ""⟩
theorem rule_35382b1984c0_60 (e) :
    evaluate check_35382b1984c0_60 e = .opposed ↔ Violated check_35382b1984c0_60 e :=
  conflict_iff _ _
example : tests check_35382b1984c0_60 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第六十七条（节选）　无法鉴定、检测的，有关鉴定、检测机构应当书面说明理由。
分句条件义务
-/
def check_35382b1984c0_67 : Branch := ⟨.d, "无法鉴定、检测的", "有关鉴定、检测机构", "书面说明理由", ""⟩
theorem rule_35382b1984c0_67 (e) :
    evaluate check_35382b1984c0_67 e = .opposed ↔ Violated check_35382b1984c0_67 e :=
  conflict_iff _ _
example : tests check_35382b1984c0_67 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a8d36108cb
原文节选
第十二条（节选）　造成他人损失的，应当依法给予补偿。
分句条件义务
-/
def check_837e4969f6ce_12 : Branch := ⟨.d, "造成他人损失的", "", "依法给予补偿", ""⟩
theorem rule_837e4969f6ce_12 (e) :
    evaluate check_837e4969f6ce_12 e = .opposed ↔ Violated check_837e4969f6ce_12 e :=
  conflict_iff _ _
example : tests check_837e4969f6ce_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a74366094c
原文节选
第十八条（节选）　能源生产经营单位不得向本单位职工及其他用户无偿或者低于政府定价、市场价提供能源，不得向本单位职工按照能源消费量给予补贴。
两项禁止
-/
def check_c18e0e5a40f5_18 : Branch := ⟨.bb, "", "能源生产经营单位", "向本单位职工及其他用户无偿或者低于政府定价、市场价提供能源", "向本单位职工按照能源消费量给予补贴"⟩
theorem rule_c18e0e5a40f5_18 (e) :
    evaluate check_c18e0e5a40f5_18 e = .opposed ↔ Violated check_c18e0e5a40f5_18 e :=
  conflict_iff _ _
example : tests check_c18e0e5a40f5_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a74366094c
原文节选
第二十六条（节选）　建筑工程规划设计方案不符合建筑节能强制性标准的，自然资源主管部门不得颁发建设工程规划许可证；
分句条件禁止
-/
def check_c18e0e5a40f5_26 : Branch := ⟨.b, "建筑工程规划设计方案不符合建筑节能强制性标准的", "自然资源主管部门", "颁发建设工程规划许可证", ""⟩
theorem rule_c18e0e5a40f5_26 (e) :
    evaluate check_c18e0e5a40f5_26 e = .opposed ↔ Violated check_c18e0e5a40f5_26 e :=
  conflict_iff _ _
example : tests check_c18e0e5a40f5_26 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第十三条（节选）　机动车驾驶培训机构应当按照国家有关规定和教学大纲进行驾驶培训，不得减少培训内容或者降低培训标准。
义务与禁止
-/
def check_618dfc6ecd17_13 : Branch := ⟨.db, "", "机动车驾驶培训机构", "按照国家有关规定和教学大纲进行驾驶培训", "减少培训内容或者降低培训标准"⟩
theorem rule_618dfc6ecd17_13 (e) :
    evaluate check_618dfc6ecd17_13 e = .opposed ↔ Violated check_618dfc6ecd17_13 e :=
  conflict_iff _ _
example : tests check_618dfc6ecd17_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第三十八条（节选）　机动车行经人行横道时，应当减速行驶；
分句条件义务
-/
def check_618dfc6ecd17_38 : Branch := ⟨.d, "机动车行经人行横道时", "", "减速行驶", ""⟩
theorem rule_618dfc6ecd17_38 (e) :
    evaluate check_618dfc6ecd17_38 e = .opposed ↔ Violated check_618dfc6ecd17_38 e :=
  conflict_iff _ _
example : tests check_618dfc6ecd17_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第四十七条（节选）　摩托车行驶时，驾驶人及乘坐人员应当按规定戴摩托车专用安全头盔，并系扣牢固。
条件下的两项义务
-/
def check_618dfc6ecd17_47 : Branch := ⟨.dd, "摩托车行驶时", "驾驶人及乘坐人员", "按规定戴摩托车专用安全头盔", "系扣牢固"⟩
theorem rule_618dfc6ecd17_47 (e) :
    evaluate check_618dfc6ecd17_47 e = .opposed ↔ Violated check_618dfc6ecd17_47 e :=
  conflict_iff _ _
example : tests check_618dfc6ecd17_47 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第六十三条（节选）　公安机关交通管理部门经过调查后，应当根据交通事故当事人的行为对发生交通事故所起的作用以及过错程度，确定当事人的责任。
分句条件义务
-/
def check_618dfc6ecd17_63 : Branch := ⟨.d, "公安机关交通管理部门经过调查后", "", "根据交通事故当事人的行为对发生交通事故所起的作用以及过错程度，确定当事人的责任", ""⟩
theorem rule_618dfc6ecd17_63 (e) :
    evaluate check_618dfc6ecd17_63 e = .opposed ↔ Violated check_618dfc6ecd17_63 e :=
  conflict_iff _ _
example : tests check_618dfc6ecd17_63 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文节选
第十九条（节选）　误伤的，应当及时救护，并及时报告所在地的野生动物主管部门。
条件下的两项义务
-/
def check_ef334dbfde52_19 : Branch := ⟨.dd, "误伤的", "", "及时救护", "及时报告所在地的野生动物主管部门"⟩
theorem rule_ef334dbfde52_19 (e) :
    evaluate check_ef334dbfde52_19 e = .opposed ↔ Violated check_ef334dbfde52_19 e :=
  conflict_iff _ _
example : tests check_ef334dbfde52_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文节选
第三十一条（节选）　依法猎捕、经营利用野生动物或者其产品的，应当按照省人民政府野生动物主管部门会同财政、价格主管部门制定的收费标准，交纳野生动物资源保护管理费。
分句条件义务
-/
def check_ef334dbfde52_31 : Branch := ⟨.d, "依法猎捕、经营利用野生动物或者其产品的", "", "按照省人民政府野生动物主管部门会同财政、价格主管部门制定的收费标准，交纳野生动物资源保护管理费", ""⟩
theorem rule_ef334dbfde52_31 (e) :
    evaluate check_ef334dbfde52_31 e = .opposed ↔ Violated check_ef334dbfde52_31 e :=
  conflict_iff _ _
example : tests check_ef334dbfde52_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第十三条（节选）　开发利用河道、湖泊(包括岸线)、水库从事旅游项目建设的，必须符合防洪规划要求，并报有管辖权的水行政主管部门审查同意。
条件下的两项义务
-/
def check_b5d1a5ca8b9e_13 : Branch := ⟨.dd, "开发利用河道、湖泊(包括岸线)、水库从事旅游项目建设的", "", "符合防洪规划要求", "报有管辖权的水行政主管部门审查同意"⟩
theorem rule_b5d1a5ca8b9e_13 (e) :
    evaluate check_b5d1a5ca8b9e_13 e = .opposed ↔ Violated check_b5d1a5ca8b9e_13 e :=
  conflict_iff _ _
example : tests check_b5d1a5ca8b9e_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第二十五条（节选）　任何单位和个人不得破坏、侵占、毁损和擅自移动水文测报设施，不得进行危害和影响水文测报的活动。
两项禁止
-/
def check_b5d1a5ca8b9e_25 : Branch := ⟨.bb, "", "任何单位和个人", "破坏、侵占、毁损和擅自移动水文测报设施", "进行危害和影响水文测报的活动"⟩
theorem rule_b5d1a5ca8b9e_25 (e) :
    evaluate check_b5d1a5ca8b9e_25 e = .opposed ↔ Violated check_b5d1a5ca8b9e_25 e :=
  conflict_iff _ _
example : tests check_b5d1a5ca8b9e_25 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第三十九条（节选）　启用其他蓄滞洪区的，应当严格执行省人民政府批准的防御洪水方案中规定的启用条件和批准程序。
分句条件义务
-/
def check_b5d1a5ca8b9e_39 : Branch := ⟨.d, "启用其他蓄滞洪区的", "", "严格执行省人民政府批准的防御洪水方案中规定的启用条件和批准程序", ""⟩
theorem rule_b5d1a5ca8b9e_39 (e) :
    evaluate check_b5d1a5ca8b9e_39 e = .opposed ↔ Violated check_b5d1a5ca8b9e_39 e :=
  conflict_iff _ _
example : tests check_b5d1a5ca8b9e_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第五十条（节选）　建设单位和业主均无过错的，当地县级以上人民政府应当以适当方式对建设单位或者业主予以补偿。
分句条件义务
-/
def check_b5d1a5ca8b9e_50 : Branch := ⟨.d, "建设单位和业主均无过错的", "当地县级以上人民政府", "以适当方式对建设单位或者业主予以补偿", ""⟩
theorem rule_b5d1a5ca8b9e_50 (e) :
    evaluate check_b5d1a5ca8b9e_50 e = .opposed ↔ Violated check_b5d1a5ca8b9e_50 e :=
  conflict_iff _ _
example : tests check_b5d1a5ca8b9e_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第四十一条（节选）　审计机关依法查询被审计单位在金融机构账户的，应当持县级以上人民政府审计机关负责人签发的协助查询单位账户通知书；
分句条件义务
-/
def check_b27ad4300a79_41 : Branch := ⟨.d, "审计机关依法查询被审计单位在金融机构账户的", "", "持县级以上人民政府审计机关负责人签发的协助查询单位账户通知书", ""⟩
theorem rule_b27ad4300a79_41 (e) :
    evaluate check_b27ad4300a79_41 e = .opposed ↔ Violated check_b27ad4300a79_41 e :=
  conflict_iff _ _
example : tests check_b27ad4300a79_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第十二条（节选）　父母或者其他监护人应当保障未成年人的睡眠、娱乐和体育锻炼时间，不得加重未成年人学习负担。
义务与禁止
-/
def check_54b4d3be4eb1_12 : Branch := ⟨.db, "", "父母或者其他监护人", "保障未成年人的睡眠、娱乐和体育锻炼时间", "加重未成年人学习负担"⟩
theorem rule_54b4d3be4eb1_12 (e) :
    evaluate check_54b4d3be4eb1_12 e = .opposed ↔ Violated check_54b4d3be4eb1_12 e :=
  conflict_iff _ _
example : tests check_54b4d3be4eb1_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文节选
第二十五条（节选）　家畜定点屠宰企业屠宰的种猪、晚阉猪等生猪产品出厂（点）时，应当加施专用检验标志，并在肉品品质检验合格证上标明种猪、晚阉猪信息。
条件下的两项义务
-/
def check_8049c53ef6ec_25 : Branch := ⟨.dd, "家畜定点屠宰企业屠宰的种猪、晚阉猪等生猪产品出厂（点）时", "", "加施专用检验标志", "在肉品品质检验合格证上标明种猪、晚阉猪信息"⟩
theorem rule_8049c53ef6ec_25 (e) :
    evaluate check_8049c53ef6ec_25 e = .opposed ↔ Violated check_8049c53ef6ec_25 e :=
  conflict_iff _ _
example : tests check_8049c53ef6ec_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861c53520d8
原文节选
第十条（节选）　在招录其他人员时，不得歧视少数民族公民。
分句条件禁止
-/
def check_6cb481994a2c_10 : Branch := ⟨.b, "在招录其他人员时", "", "歧视少数民族公民", ""⟩
theorem rule_6cb481994a2c_10 (e) :
    evaluate check_6cb481994a2c_10 e = .opposed ↔ Violated check_6cb481994a2c_10 e :=
  conflict_iff _ _
example : tests check_6cb481994a2c_10 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861c53520d8
原文节选
第十一条（节选）　各级国家机关、社会团体、企业、事业单位在制定涉及少数民族的重大问题的计划和措施时，应当与少数民族代表充分协商，并征求民族事务部门的意见。
条件下的两项义务
-/
def check_6cb481994a2c_11 : Branch := ⟨.dd, "各级国家机关、社会团体、企业、事业单位在制定涉及少数民族的重大问题的计划和措施时", "", "与少数民族代表充分协商", "征求民族事务部门的意见"⟩
theorem rule_6cb481994a2c_11 (e) :
    evaluate check_6cb481994a2c_11 e = .opposed ↔ Violated check_6cb481994a2c_11 e :=
  conflict_iff _ _
example : tests check_6cb481994a2c_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第四十七条（节选）　培训机构应当按照有关部门的要求提供培训服务，不得采取虚报培训人数或者培训时间等手段套取政府培训补贴。
义务与禁止
-/
def check_57e3d3b5b0ff_47 : Branch := ⟨.db, "", "培训机构", "按照有关部门的要求提供培训服务", "采取虚报培训人数或者培训时间等手段套取政府培训补贴"⟩
theorem rule_57e3d3b5b0ff_47 (e) :
    evaluate check_57e3d3b5b0ff_47 e = .opposed ↔ Violated check_57e3d3b5b0ff_47 e :=
  conflict_iff _ _
example : tests check_57e3d3b5b0ff_47 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
