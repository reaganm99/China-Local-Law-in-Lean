import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第十五条（节选）　居（村）民委员会、学校、教师发现未入学的适龄儿童、少年或者辍学学生的，应当及时向县级人民政府教育主管部门或者乡镇人民政府、街道办事处报告，
及时办理
-/
def check_2df52d3c7884_15 : Rule := ⟨.time, "居（村）民委员会、学校、教师发现未入学的适龄儿童、少年或者辍学学生的，", "及时", "向县级人民政府教育主管部门或者乡镇人民政府、街道办事处报告"⟩
theorem rule_2df52d3c7884_15 (e : Evidence) :
    review check_2df52d3c7884_15 e = .complete ↔ fulfilled check_2df52d3c7884_15 e :=
  complete_iff check_2df52d3c7884_15 e
example : tests check_2df52d3c7884_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第三十一条（节选）　教师在工作岗位上遇到涉及学生人身安全的紧急情况，应当及时采取措施，
及时办理
-/
def check_2df52d3c7884_31 : Rule := ⟨.time, "教师在工作岗位上遇到涉及学生人身安全的紧急情况，", "及时", "采取措施"⟩
theorem rule_2df52d3c7884_31 (e : Evidence) :
    review check_2df52d3c7884_31 e = .complete ↔ fulfilled check_2df52d3c7884_31 e :=
  complete_iff check_2df52d3c7884_31 e
example : tests check_2df52d3c7884_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文节选
第二十一条（节选）　施工结束后，施工单位应当及时清理场地，
及时办理
-/
def check_764ab554921e_21 : Rule := ⟨.time, "施工结束后，施工单位", "及时", "清理场地"⟩
theorem rule_764ab554921e_21 (e : Evidence) :
    review check_764ab554921e_21 e = .complete ↔ fulfilled check_764ab554921e_21 e :=
  complete_iff check_764ab554921e_21 e
example : tests check_764ab554921e_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文节选
第十八条（节选）　对桥梁、隧道、高边坡、深基坑、通航建筑物、大型临时围堰等工程，承担初步设计的单位应当按照国家和省有关规定进行安全风险评估，
依指定依据办理
-/
def check_27bf1934bd0d_18 : Rule := ⟨.basis, "对桥梁、隧道、高边坡、深基坑、通航建筑物、大型临时围堰等工程，承担初步设计的单位", "按照国家和省有关规定", "进行安全风险评估"⟩
theorem rule_27bf1934bd0d_18 (e : Evidence) :
    review check_27bf1934bd0d_18 e = .complete ↔ fulfilled check_27bf1934bd0d_18 e :=
  complete_iff check_27bf1934bd0d_18 e
example : tests check_27bf1934bd0d_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文节选
第三十条（节选）　个人求职，应当如实提供个人基本信息以及与应聘岗位相关的知识、技能、工作经历等情况，
如实提供
-/
def check_c2c209d22cd7_30 : Rule := ⟨.truthful, "个人求职，", "如实", "提供个人基本信息以及与应聘岗位相关的知识、技能、工作经历等情况"⟩
theorem rule_c2c209d22cd7_30 (e : Evidence) :
    review check_c2c209d22cd7_30 e = .complete ↔ fulfilled check_c2c209d22cd7_30 e :=
  complete_iff check_c2c209d22cd7_30 e
example : tests check_c2c209d22cd7_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第四十七条（节选）　对破坏或者擅自迁移、拆除、售卖传统建筑、构件的行为，村（居）民委员会应当及时劝阻制止，
及时办理
-/
def check_ec49ceb88006_47 : Rule := ⟨.time, "对破坏或者擅自迁移、拆除、售卖传统建筑、构件的行为，村（居）民委员会", "及时", "劝阻制止"⟩
theorem rule_ec49ceb88006_47 (e : Evidence) :
    review check_ec49ceb88006_47 e = .complete ↔ fulfilled check_ec49ceb88006_47 e :=
  complete_iff check_ec49ceb88006_47 e
example : tests check_ec49ceb88006_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省保护人民代表大会代表人身自由的规定》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920a9d7e8d243d
原文节选
第三条（节选）　县级以上地方各级人民代表大会代表如果因为现行犯被刑事拘留或者留置盘问，执行机关应当立即向代表所属该级人民代表大会主席团或者常务委员会报告。
立即办理
-/
def check_884a6399b243_3 : Rule := ⟨.time, "县级以上地方各级人民代表大会代表如果因为现行犯被刑事拘留或者留置盘问，执行机关", "立即", "向代表所属该级人民代表大会主席团或者常务委员会报告"⟩
theorem rule_884a6399b243_3 (e : Evidence) :
    review check_884a6399b243_3 e = .complete ↔ fulfilled check_884a6399b243_3 e :=
  complete_iff check_884a6399b243_3 e
example : tests check_884a6399b243_3 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省保护性开采的特定矿种管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9936e7c0833
原文节选
第十六条（节选）　保护性矿种的选冶矿生产企业，应当定期向所在地的县级人民政府自然资源主管部门及有关行业管理部门报送选冶矿生产数量、产品流向等资料。
周期办理
-/
def check_8c0f1066c9fe_16 : Rule := ⟨.period, "保护性矿种的选冶矿生产企业，", "定期", "向所在地的县级人民政府自然资源主管部门及有关行业管理部门报送选冶矿生产数量、产品流向等资料"⟩
theorem rule_8c0f1066c9fe_16 (e : Evidence) :
    review check_8c0f1066c9fe_16 e = .complete ↔ fulfilled check_8c0f1066c9fe_16 e :=
  complete_iff check_8c0f1066c9fe_16 e
example : tests check_8c0f1066c9fe_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文节选
第七条（节选）　县级以上人民政府林业主管部门或者其他有关部门、机关对举报或者控告，应当及时依法处理。
及时办理
-/
def check_8654a3aeaf9c_7 : Rule := ⟨.time, "县级以上人民政府林业主管部门或者其他有关部门、机关对举报或者控告，", "及时", "依法处理"⟩
theorem rule_8654a3aeaf9c_7 (e : Evidence) :
    review check_8654a3aeaf9c_7 e = .complete ↔ fulfilled check_8654a3aeaf9c_7 e :=
  complete_iff check_8654a3aeaf9c_7 e
example : tests check_8654a3aeaf9c_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文节选
第三十二条（节选）　任何单位和个人发现受伤、病弱、饥饿、受困、迷途的白鹤时，应当及时予以保护并报告当地县级人民政府林业主管部门，
及时办理
-/
def check_8654a3aeaf9c_32 : Rule := ⟨.time, "任何单位和个人发现受伤、病弱、饥饿、受困、迷途的白鹤时，", "及时", "予以保护并报告当地县级人民政府林业主管部门"⟩
theorem rule_8654a3aeaf9c_32 (e : Evidence) :
    review check_8654a3aeaf9c_32 e = .complete ↔ fulfilled check_8654a3aeaf9c_32 e :=
  complete_iff check_8654a3aeaf9c_32 e
example : tests check_8654a3aeaf9c_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第三十七条（节选）　公安机关交通管理部门发现已经投入使用的公路或者配套设施存在交通安全隐患，需要对公路限速进行调整或者完善安全设施的，应当及时向当地人民政府报告，
及时办理
-/
def check_831da815302e_37 : Rule := ⟨.time, "公安机关交通管理部门发现已经投入使用的公路或者配套设施存在交通安全隐患，需要对公路限速进行调整或者完善安全设施的，", "及时", "向当地人民政府报告"⟩
theorem rule_831da815302e_37 (e : Evidence) :
    review check_831da815302e_37 e = .complete ↔ fulfilled check_831da815302e_37 e :=
  complete_iff check_831da815302e_37 e
example : tests check_831da815302e_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第五十三条（节选）　在高速公路上发生交通事故的，公安机关交通管理部门、交通运输主管部门应当立即派员赶赴现场，
立即办理
-/
def check_831da815302e_53 : Rule := ⟨.time, "在高速公路上发生交通事故的，公安机关交通管理部门、交通运输主管部门", "立即", "派员赶赴现场"⟩
theorem rule_831da815302e_53 (e : Evidence) :
    review check_831da815302e_53 e = .complete ↔ fulfilled check_831da815302e_53 e :=
  complete_iff check_831da815302e_53 e
example : tests check_831da815302e_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第二十八条（节选）　公安机关交通管理部门在处理交通事故时，涉及损坏公路路产的，应当及时通知有关交通运输管理部门参与处理。
及时办理
-/
def check_ce5dd1c93fb7_28 : Rule := ⟨.time, "公安机关交通管理部门在处理交通事故时，涉及损坏公路路产的，", "及时", "通知有关交通运输管理部门参与处理"⟩
theorem rule_ce5dd1c93fb7_28 (e : Evidence) :
    review check_ce5dd1c93fb7_28 e = .complete ↔ fulfilled check_ce5dd1c93fb7_28 e :=
  complete_iff check_ce5dd1c93fb7_28 e
example : tests check_ce5dd1c93fb7_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第三十二条（节选）　维修质量不合格的，维修者应当免费重新修理；
免费办理
-/
def check_da1a1e9ed21e_32 : Rule := ⟨.free, "维修质量不合格的，维修者", "免费", "重新修理"⟩
theorem rule_da1a1e9ed21e_32 (e : Evidence) :
    review check_da1a1e9ed21e_32 e = .complete ↔ fulfilled check_da1a1e9ed21e_32 e :=
  complete_iff check_da1a1e9ed21e_32 e
example : tests check_da1a1e9ed21e_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第四十一条（节选）　被检查单位、个人应当如实反映情况，
如实提供
-/
def check_9daca2d18a89_41 : Rule := ⟨.truthful, "被检查单位、个人", "如实", "反映情况"⟩
theorem rule_9daca2d18a89_41 (e : Evidence) :
    review check_9daca2d18a89_41 e = .complete ↔ fulfilled check_9daca2d18a89_41 e :=
  complete_iff check_9daca2d18a89_41 e
example : tests check_9daca2d18a89_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第四十三条（节选）　发生农业生态环境污染突发事件时，当地农业、环境保护主管部门应当及时向本级人民政府报告，
及时办理
-/
def check_9daca2d18a89_43 : Rule := ⟨.time, "发生农业生态环境污染突发事件时，当地农业、环境保护主管部门", "及时", "向本级人民政府报告"⟩
theorem rule_9daca2d18a89_43 (e : Evidence) :
    review check_9daca2d18a89_43 e = .complete ↔ fulfilled check_9daca2d18a89_43 e :=
  complete_iff check_9daca2d18a89_43 e
example : tests check_9daca2d18a89_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第四十四条（节选）　因发生事故或者突发性事件，造成或者可能造成农业生态环境污染的单位或者个人，应当立即采取有效防治措施控制、减轻或者消除污染，
立即办理
-/
def check_9daca2d18a89_44 : Rule := ⟨.time, "因发生事故或者突发性事件，造成或者可能造成农业生态环境污染的单位或者个人，", "立即", "采取有效防治措施控制、减轻或者消除污染"⟩
theorem rule_9daca2d18a89_44 (e : Evidence) :
    review check_9daca2d18a89_44 e = .complete ↔ fulfilled check_9daca2d18a89_44 e :=
  complete_iff check_9daca2d18a89_44 e
example : tests check_9daca2d18a89_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a1ac4a08c7
原文节选
第二十三条（节选）　县级以上人民政府下拨给村民委员会的村级财政性补助资金，应当及时足额拨付到位，
及时办理
-/
def check_56059db365a8_23 : Rule := ⟨.time, "县级以上人民政府下拨给村民委员会的村级财政性补助资金，", "及时", "足额拨付到位"⟩
theorem rule_56059db365a8_23 (e : Evidence) :
    review check_56059db365a8_23 e = .complete ↔ fulfilled check_56059db365a8_23 e :=
  complete_iff check_56059db365a8_23 e
example : tests check_56059db365a8_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第二十四条（节选）　印刷或者复制企业发现印刷或者复制的出版物违反法律、法规规定的，应当立即停止印刷或者复制，
立即办理
-/
def check_246ea1019564_24 : Rule := ⟨.time, "印刷或者复制企业发现印刷或者复制的出版物违反法律、法规规定的，", "立即", "停止印刷或者复制"⟩
theorem rule_246ea1019564_24 (e : Evidence) :
    review check_246ea1019564_24 e = .complete ↔ fulfilled check_246ea1019564_24 e :=
  complete_iff check_246ea1019564_24 e
example : tests check_246ea1019564_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第四十一条（节选）　出版行政部门书面告知停止出版、制作、印刷或者复制、进口、发行的出版物，有关单位和个人应当及时上缴或者等候处理，
及时办理
-/
def check_246ea1019564_41 : Rule := ⟨.time, "出版行政部门书面告知停止出版、制作、印刷或者复制、进口、发行的出版物，有关单位和个人", "及时", "上缴或者等候处理"⟩
theorem rule_246ea1019564_41 (e : Evidence) :
    review check_246ea1019564_41 e = .complete ↔ fulfilled check_246ea1019564_41 e :=
  complete_iff check_246ea1019564_41 e
example : tests check_246ea1019564_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文节选
第十条（节选）　省人民政府农业农村主管部门应当按照国家规定制定全省动物疫病强制免疫计划；
依指定依据办理
-/
def check_e318118f0e45_10 : Rule := ⟨.basis, "省人民政府农业农村主管部门", "按照国家规定", "制定全省动物疫病强制免疫计划"⟩
theorem rule_e318118f0e45_10 (e : Evidence) :
    review check_e318118f0e45_10 e = .complete ↔ fulfilled check_e318118f0e45_10 e :=
  complete_iff check_e318118f0e45_10 e
example : tests check_e318118f0e45_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文节选
第三十六条（节选）　任何单位和个人发现有疫病、疑似疫病或者非正常死亡的野生动物，应当立即报告当地林业或者农业农村主管部门。
立即办理
-/
def check_e318118f0e45_36 : Rule := ⟨.time, "任何单位和个人发现有疫病、疑似疫病或者非正常死亡的野生动物，", "立即", "报告当地林业或者农业农村主管部门"⟩
theorem rule_e318118f0e45_36 (e : Evidence) :
    review check_e318118f0e45_36 e = .complete ↔ fulfilled check_e318118f0e45_36 e :=
  complete_iff check_e318118f0e45_36 e
example : tests check_e318118f0e45_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省反窃电办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9989e3407dd
原文节选
第十九条（节选）　电力主管部门对立案的窃电案件，应当及时指派电力监督检查人员进行调查，
及时办理
-/
def check_d0bce740ef96_19 : Rule := ⟨.time, "电力主管部门对立案的窃电案件，", "及时", "指派电力监督检查人员进行调查"⟩
theorem rule_d0bce740ef96_19 (e : Evidence) :
    review check_d0bce740ef96_19 e = .complete ↔ fulfilled check_d0bce740ef96_19 e :=
  complete_iff check_d0bce740ef96_19 e
example : tests check_d0bce740ef96_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第十四条（节选）　网信、通信管理部门在履行职责过程中，发现涉嫌间谍行为的网络信息内容或者网络攻击等风险的，应当及时通报国家安全机关并配合开展相关调查处置工作。
及时办理
-/
def check_a2d805f53855_14 : Rule := ⟨.time, "网信、通信管理部门在履行职责过程中，发现涉嫌间谍行为的网络信息内容或者网络攻击等风险的，", "及时", "通报国家安全机关并配合开展相关调查处置工作"⟩
theorem rule_a2d805f53855_14 (e : Evidence) :
    review check_a2d805f53855_14 e = .complete ↔ fulfilled check_a2d805f53855_14 e :=
  complete_iff check_a2d805f53855_14 e
example : tests check_a2d805f53855_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第八条（节选）　选举委员会应当及时公布选举信息。
及时办理
-/
def check_a29e12877af3_8 : Rule := ⟨.time, "选举委员会", "及时", "公布选举信息"⟩
theorem rule_a29e12877af3_8 (e : Evidence) :
    review check_a29e12877af3_8 e = .complete ↔ fulfilled check_a29e12877af3_8 e :=
  complete_iff check_a29e12877af3_8 e
example : tests check_a29e12877af3_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第六十八条（节选）　主持选举的机构发现有破坏选举的行为或者收到对破坏选举行为的举报，应当及时依法调查处理；
及时办理
-/
def check_a29e12877af3_68 : Rule := ⟨.time, "主持选举的机构发现有破坏选举的行为或者收到对破坏选举行为的举报，", "及时", "依法调查处理"⟩
theorem rule_a29e12877af3_68 (e : Evidence) :
    review check_a29e12877af3_68 e = .complete ↔ fulfilled check_a29e12877af3_68 e :=
  complete_iff check_a29e12877af3_68 e
example : tests check_a29e12877af3_68 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第六条（节选）　地质灾害易发区人民政府应当定期组织机关人员、村（居）民委员会负责人参加地质灾害防治应急培训。
周期办理
-/
def check_7ae6630cecfb_6 : Rule := ⟨.period, "地质灾害易发区人民政府", "定期", "组织机关人员、村（居）民委员会负责人参加地质灾害防治应急培训"⟩
theorem rule_7ae6630cecfb_6 (e : Evidence) :
    review check_7ae6630cecfb_6 e = .complete ↔ fulfilled check_7ae6630cecfb_6 e :=
  complete_iff check_7ae6630cecfb_6 e
example : tests check_7ae6630cecfb_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第十一条（节选）　地质灾害防治规划经批准后，应当及时向社会公布，
及时办理
-/
def check_7ae6630cecfb_11 : Rule := ⟨.time, "地质灾害防治规划经批准后，", "及时", "向社会公布"⟩
theorem rule_7ae6630cecfb_11 (e : Evidence) :
    review check_7ae6630cecfb_11 e = .complete ↔ fulfilled check_7ae6630cecfb_11 e :=
  complete_iff check_7ae6630cecfb_11 e
example : tests check_7ae6630cecfb_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第二十九条（节选）　发现地质灾害险情或者灾情的单位和个人，应当立即报告当地人民政府或者应急管理部门、地质灾害防治主管部门。
立即办理
-/
def check_7ae6630cecfb_29 : Rule := ⟨.time, "发现地质灾害险情或者灾情的单位和个人，", "立即", "报告当地人民政府或者应急管理部门、地质灾害防治主管部门"⟩
theorem rule_7ae6630cecfb_29 (e : Evidence) :
    review check_7ae6630cecfb_29 e = .complete ↔ fulfilled check_7ae6630cecfb_29 e :=
  complete_iff check_7ae6630cecfb_29 e
example : tests check_7ae6630cecfb_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第五十三条（节选）　城市、镇规划建设用地内集体土地和乡、村庄规划区内国有土地上的建设项目，应当按照城市、镇规划建设用地内国有土地上建设项目审批的规定办理规划审批手续。
依指定依据办理
-/
def check_e1b3cf9d3cad_53 : Rule := ⟨.basis, "城市、镇规划建设用地内集体土地和乡、村庄规划区内国有土地上的建设项目，", "按照城市、镇规划建设用地内国有土地上建设项目审批的规定", "办理规划审批手续"⟩
theorem rule_e1b3cf9d3cad_53 (e : Evidence) :
    review check_e1b3cf9d3cad_53 e = .complete ↔ fulfilled check_e1b3cf9d3cad_53 e :=
  complete_iff check_e1b3cf9d3cad_53 e
example : tests check_e1b3cf9d3cad_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第二十二条（节选）　以划拨方式取得的土地使用权，确需转让的，转让方应当书面提出申请，
书面方式
-/
def check_0a05f7f7fd9a_22 : Rule := ⟨.written, "以划拨方式取得的土地使用权，确需转让的，转让方", "书面", "提出申请"⟩
theorem rule_0a05f7f7fd9a_22 (e : Evidence) :
    review check_0a05f7f7fd9a_22 e = .complete ↔ fulfilled check_0a05f7f7fd9a_22 e :=
  complete_iff check_0a05f7f7fd9a_22 e
example : tests check_0a05f7f7fd9a_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第三十七条（节选）　省人民政府自然资源部门应当会同住房城乡建设部门制定既有土地混合开发利用和存量建筑功能转换的指导意见，
会同办理
-/
def check_17ff11528cde_37 : Rule := ⟨.joint, "省人民政府自然资源部门", "会同住房城乡建设部门", "制定既有土地混合开发利用和存量建筑功能转换的指导意见"⟩
theorem rule_17ff11528cde_37 (e : Evidence) :
    review check_17ff11528cde_37 e = .complete ↔ fulfilled check_17ff11528cde_37 e :=
  complete_iff check_17ff11528cde_37 e
example : tests check_17ff11528cde_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第十三条（节选）　省人民政府市场监督管理部门应当会同生态环境等部门制定和公布低挥发性有机物含量产品目录和高挥发性有机物含量产品目录。
会同办理
-/
def check_22c0a992b1de_13 : Rule := ⟨.joint, "省人民政府市场监督管理部门", "会同生态环境等部门", "制定和公布低挥发性有机物含量产品目录和高挥发性有机物含量产品目录"⟩
theorem rule_22c0a992b1de_13 (e : Evidence) :
    review check_22c0a992b1de_13 e = .complete ↔ fulfilled check_22c0a992b1de_13 e :=
  complete_iff check_22c0a992b1de_13 e
example : tests check_22c0a992b1de_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第六十一条（节选）　被检查单位应当如实反映情况，
如实提供
-/
def check_22c0a992b1de_61 : Rule := ⟨.truthful, "被检查单位", "如实", "反映情况"⟩
theorem rule_22c0a992b1de_61 (e : Evidence) :
    review check_22c0a992b1de_61 e = .complete ↔ fulfilled check_22c0a992b1de_61 e :=
  complete_iff check_22c0a992b1de_61 e
example : tests check_22c0a992b1de_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第六十五条（节选）　县级以上人民政府应当每年向本级人民代表大会或者其常务委员会报告大气环境质量状况和环境保护目标完成情况；
逐年办理
-/
def check_22c0a992b1de_65 : Rule := ⟨.period, "县级以上人民政府", "每年", "向本级人民代表大会或者其常务委员会报告大气环境质量状况和环境保护目标完成情况"⟩
theorem rule_22c0a992b1de_65 (e : Evidence) :
    review check_22c0a992b1de_65 e = .complete ↔ fulfilled check_22c0a992b1de_65 e :=
  complete_iff check_22c0a992b1de_65 e
example : tests check_22c0a992b1de_65 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第四十三条（节选）　负有安全生产监督管理职责的部门对举报内容应当及时组织核查，
及时办理
-/
def check_3dc590c7f321_43 : Rule := ⟨.time, "负有安全生产监督管理职责的部门对举报内容", "及时", "组织核查"⟩
theorem rule_3dc590c7f321_43 (e : Evidence) :
    review check_3dc590c7f321_43 e = .complete ↔ fulfilled check_3dc590c7f321_43 e :=
  complete_iff check_3dc590c7f321_43 e
example : tests check_3dc590c7f321_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第九条（节选）　单独修建的人民防空工程所需建设用地由用地单位提出申请，县级以上人民政府自然资源主管部门应当及时依法办理建设用地审批手续。
及时办理
-/
def check_313f0374b5f5_9 : Rule := ⟨.time, "单独修建的人民防空工程所需建设用地由用地单位提出申请，县级以上人民政府自然资源主管部门", "及时", "依法办理建设用地审批手续"⟩
theorem rule_313f0374b5f5_9 (e : Evidence) :
    review check_313f0374b5f5_9 e = .complete ↔ fulfilled check_313f0374b5f5_9 e :=
  complete_iff check_313f0374b5f5_9 e
example : tests check_313f0374b5f5_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第十六条（节选）　建设和开发利用人民防空工程，有关部门应当按照国家、大军区和省人民政府的有关规定给予优惠。
依指定依据办理
-/
def check_313f0374b5f5_16 : Rule := ⟨.basis, "建设和开发利用人民防空工程，有关部门", "按照国家、大军区和省人民政府的有关规定", "给予优惠"⟩
theorem rule_313f0374b5f5_16 (e : Evidence) :
    review check_313f0374b5f5_16 e = .complete ↔ fulfilled check_313f0374b5f5_16 e :=
  complete_iff check_313f0374b5f5_16 e
example : tests check_313f0374b5f5_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第四十三条（节选）　登记机构受理变更申请后，应当及时对申请材料进行审核，
及时办理
-/
def check_e091b4510f99_43 : Rule := ⟨.time, "登记机构受理变更申请后，", "及时", "对申请材料进行审核"⟩
theorem rule_e091b4510f99_43 (e : Evidence) :
    review check_e091b4510f99_43 e = .complete ↔ fulfilled check_e091b4510f99_43 e :=
  complete_iff check_e091b4510f99_43 e
example : tests check_e091b4510f99_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eaad349206ba
原文节选
第二十七条（节选）　台湾事务办事机构或者其他有关部门接到投诉后，应当及时受理、核实，
及时办理
-/
def check_287fae14f6aa_27 : Rule := ⟨.time, "台湾事务办事机构或者其他有关部门接到投诉后，", "及时", "受理、核实"⟩
theorem rule_287fae14f6aa_27 (e : Evidence) :
    review check_287fae14f6aa_27 e = .complete ↔ fulfilled check_287fae14f6aa_27 e :=
  complete_iff check_287fae14f6aa_27 e
example : tests check_287fae14f6aa_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第十六条（节选）　视察或者专题调查研究结束后，人民代表大会有关专门委员会或者常务委员会有关工作机构应当及时提出视察或者专题调查研究报告，
及时办理
-/
def check_269aa5382a83_16 : Rule := ⟨.time, "视察或者专题调查研究结束后，人民代表大会有关专门委员会或者常务委员会有关工作机构", "及时", "提出视察或者专题调查研究报告"⟩
theorem rule_269aa5382a83_16 (e : Evidence) :
    review check_269aa5382a83_16 e = .complete ↔ fulfilled check_269aa5382a83_16 e :=
  complete_iff check_269aa5382a83_16 e
example : tests check_269aa5382a83_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第二十四条（节选）　有关专门委员会或者常务委员会有关工作机构应当及时了解掌握审议意见的研究处理情况和决议的执行情况，
及时办理
-/
def check_269aa5382a83_24 : Rule := ⟨.time, "有关专门委员会或者常务委员会有关工作机构", "及时", "了解掌握审议意见的研究处理情况和决议的执行情况"⟩
theorem rule_269aa5382a83_24 (e : Evidence) :
    review check_269aa5382a83_24 e = .complete ↔ fulfilled check_269aa5382a83_24 e :=
  complete_iff check_269aa5382a83_24 e
example : tests check_269aa5382a83_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第四十三条（节选）　相关部门、单位及其工作人员应当如实反映情况，
如实提供
-/
def check_269aa5382a83_43 : Rule := ⟨.truthful, "相关部门、单位及其工作人员", "如实", "反映情况"⟩
theorem rule_269aa5382a83_43 (e : Evidence) :
    review check_269aa5382a83_43 e = .complete ↔ fulfilled check_269aa5382a83_43 e :=
  complete_iff check_269aa5382a83_43 e
example : tests check_269aa5382a83_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第四十五条（节选）　执法检查结束后，执法检查组应当及时提出执法检查报告，
及时办理
-/
def check_269aa5382a83_45 : Rule := ⟨.time, "执法检查结束后，执法检查组", "及时", "提出执法检查报告"⟩
theorem rule_269aa5382a83_45 (e : Evidence) :
    review check_269aa5382a83_45 e = .complete ↔ fulfilled check_269aa5382a83_45 e :=
  complete_iff check_269aa5382a83_45 e
example : tests check_269aa5382a83_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第五十三条（节选）　与会的人民政府及其有关部门、监察委员会、人民法院、人民检察院的有关负责人应当当场回答询问；
当场办理
-/
def check_269aa5382a83_53 : Rule := ⟨.time, "与会的人民政府及其有关部门、监察委员会、人民法院、人民检察院的有关负责人", "当场", "回答询问"⟩
theorem rule_269aa5382a83_53 (e : Evidence) :
    review check_269aa5382a83_53 e = .complete ↔ fulfilled check_269aa5382a83_53 e :=
  complete_iff check_269aa5382a83_53 e
example : tests check_269aa5382a83_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866ff2525c2
原文节选
第十九条（节选）　依法征收、征用、拆迁归侨、侨眷私有房屋的，拆迁人应当按照国家和本省有关规定给予合理补偿和妥善安置。
依指定依据办理
-/
def check_4fac66943432_19 : Rule := ⟨.basis, "依法征收、征用、拆迁归侨、侨眷私有房屋的，拆迁人", "按照国家和本省有关规定", "给予合理补偿和妥善安置"⟩
theorem rule_4fac66943432_19 (e : Evidence) :
    review check_4fac66943432_19 e = .complete ↔ fulfilled check_4fac66943432_19 e :=
  complete_iff check_4fac66943432_19 e
example : tests check_4fac66943432_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第七条（节选）　《慈善法》公布后设立的基金会、社会团体、社会服务机构等非营利性组织，需要登记为慈善组织的，应当依照《慈善法》的规定向县级以上人民政府民政部门申请登记。
依指定依据办理
-/
def check_b7594f51f245_7 : Rule := ⟨.basis, "《慈善法》公布后设立的基金会、社会团体、社会服务机构等非营利性组织，需要登记为慈善组织的，", "依照《慈善法》的规定", "向县级以上人民政府民政部门申请登记"⟩
theorem rule_b7594f51f245_7 (e : Evidence) :
    review check_b7594f51f245_7 e = .complete ↔ fulfilled check_b7594f51f245_7 e :=
  complete_iff check_b7594f51f245_7 e
example : tests check_b7594f51f245_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第十三条（节选）　开展公开募捐活动，涉及公共安全、公共秩序、消防等公共事项的，应当依照有关法律、法规的规定办理审批手续。
依指定依据办理
-/
def check_b7594f51f245_13 : Rule := ⟨.basis, "开展公开募捐活动，涉及公共安全、公共秩序、消防等公共事项的，", "依照有关法律、法规的规定", "办理审批手续"⟩
theorem rule_b7594f51f245_13 (e : Evidence) :
    review check_b7594f51f245_13 e = .complete ↔ fulfilled check_b7594f51f245_13 e :=
  complete_iff check_b7594f51f245_13 e
example : tests check_b7594f51f245_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第五十九条（节选）　县级以上人民政府民政部门及其他有关部门在接到投诉、举报或者新闻媒体提供的线索后，应当及时核实有关情况后依法处理，
及时办理
-/
def check_b7594f51f245_59 : Rule := ⟨.time, "县级以上人民政府民政部门及其他有关部门在接到投诉、举报或者新闻媒体提供的线索后，", "及时", "核实有关情况后依法处理"⟩
theorem rule_b7594f51f245_59 (e : Evidence) :
    review check_b7594f51f245_59 e = .complete ↔ fulfilled check_b7594f51f245_59 e :=
  complete_iff check_b7594f51f245_59 e
example : tests check_b7594f51f245_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第四十八条（节选）　招标人或者其委托的招标代理机构应当及时将数据电文形式的资格预审文件、招标文件加载至电子招标投标交易平台，
及时办理
-/
def check_db8c38cd5f79_48 : Rule := ⟨.time, "招标人或者其委托的招标代理机构", "及时", "将数据电文形式的资格预审文件、招标文件加载至电子招标投标交易平台"⟩
theorem rule_db8c38cd5f79_48 (e : Evidence) :
    review check_db8c38cd5f79_48 e = .complete ↔ fulfilled check_db8c38cd5f79_48 e :=
  complete_iff check_db8c38cd5f79_48 e
example : tests check_db8c38cd5f79_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190774b5c2b0c7b
原文节选
第十七条（节选）　对气象台站临时发布的对国计民生可能产生重大影响的灾害性天气警报和补充、订正的气象预报，应当及时增播或者插播。
及时办理
-/
def check_f9cd050fb1b9_17 : Rule := ⟨.time, "对气象台站临时发布的对国计民生可能产生重大影响的灾害性天气警报和补充、订正的气象预报，", "及时", "增播或者插播"⟩
theorem rule_f9cd050fb1b9_17 (e : Evidence) :
    review check_f9cd050fb1b9_17 e = .complete ↔ fulfilled check_f9cd050fb1b9_17 e :=
  complete_iff check_f9cd050fb1b9_17 e
example : tests check_f9cd050fb1b9_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文节选
第三十一条（节选）　生产建设活动结束后，应当及时在取土场、开挖面和存放地的裸露土地上植树种草，
及时办理
-/
def check_9635c3aa9001_31 : Rule := ⟨.time, "生产建设活动结束后，", "及时", "在取土场、开挖面和存放地的裸露土地上植树种草"⟩
theorem rule_9635c3aa9001_31 (e : Evidence) :
    review check_9635c3aa9001_31 e = .complete ↔ fulfilled check_9635c3aa9001_31 e :=
  complete_iff check_9635c3aa9001_31 e
example : tests check_9635c3aa9001_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第十四条（节选）　经营者向消费者提供商品或者服务，应当依照消费者权益保护法、产品质量法等有关法律、法规和本办法的规定履行义务。
依指定依据办理
-/
def check_35382b1984c0_14 : Rule := ⟨.basis, "经营者向消费者提供商品或者服务，", "依照消费者权益保护法、产品质量法等有关法律、法规和本办法的规定", "履行义务"⟩
theorem rule_35382b1984c0_14 (e : Evidence) :
    review check_35382b1984c0_14 e = .complete ↔ fulfilled check_35382b1984c0_14 e :=
  complete_iff check_35382b1984c0_14 e
example : tests check_35382b1984c0_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第十五条（节选）　消费者人身、财产安全遇到危险的，经营者应当及时给予救助。
及时办理
-/
def check_35382b1984c0_15 : Rule := ⟨.time, "消费者人身、财产安全遇到危险的，经营者", "及时", "给予救助"⟩
theorem rule_35382b1984c0_15 (e : Evidence) :
    review check_35382b1984c0_15 e = .complete ↔ fulfilled check_35382b1984c0_15 e :=
  complete_iff check_35382b1984c0_15 e
example : tests check_35382b1984c0_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第十六条（节选）　经营者发现其提供的商品或者服务存在缺陷，有危及人身、财产安全危险的，应当立即向有关行政主管部门报告和告知消费者、消费者权益保护委员会，
立即办理
-/
def check_35382b1984c0_16 : Rule := ⟨.time, "经营者发现其提供的商品或者服务存在缺陷，有危及人身、财产安全危险的，", "立即", "向有关行政主管部门报告和告知消费者、消费者权益保护委员会"⟩
theorem rule_35382b1984c0_16 (e : Evidence) :
    review check_35382b1984c0_16 e = .complete ↔ fulfilled check_35382b1984c0_16 e :=
  complete_iff check_35382b1984c0_16 e
example : tests check_35382b1984c0_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第三十二条（节选）　订立保险合同，采用保险人提供的格式条款的，保险人应当如实向投保人说明合同的内容。
如实提供
-/
def check_35382b1984c0_32 : Rule := ⟨.truthful, "订立保险合同，采用保险人提供的格式条款的，保险人", "如实", "向投保人说明合同的内容"⟩
theorem rule_35382b1984c0_32 (e : Evidence) :
    review check_35382b1984c0_32 e = .complete ↔ fulfilled check_35382b1984c0_32 e :=
  complete_iff check_35382b1984c0_32 e
example : tests check_35382b1984c0_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第三十七条（节选）　因经营者的原因需要返工、重作的，经营者应当免费返工、重作。
免费办理
-/
def check_35382b1984c0_37 : Rule := ⟨.free, "因经营者的原因需要返工、重作的，经营者", "免费", "返工、重作"⟩
theorem rule_35382b1984c0_37 (e : Evidence) :
    review check_35382b1984c0_37 e = .complete ↔ fulfilled check_35382b1984c0_37 e :=
  complete_iff check_35382b1984c0_37 e
example : tests check_35382b1984c0_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287028d32e47
原文节选
第十四条（节选）　发生自然灾害和突发事件，当地红十字会应当及时组织救助，
及时办理
-/
def check_161d08e058a3_14 : Rule := ⟨.time, "发生自然灾害和突发事件，当地红十字会", "及时", "组织救助"⟩
theorem rule_161d08e058a3_14 (e : Evidence) :
    review check_161d08e058a3_14 e = .complete ↔ fulfilled check_161d08e058a3_14 e :=
  complete_iff check_161d08e058a3_14 e
example : tests check_161d08e058a3_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第十三条（节选）　赡养人应当定期探望入住养老机构的老年人。
周期办理
-/
def check_a0a3e8b3a550_13 : Rule := ⟨.period, "赡养人", "定期", "探望入住养老机构的老年人"⟩
theorem rule_a0a3e8b3a550_13 (e : Evidence) :
    review check_a0a3e8b3a550_13 e = .complete ↔ fulfilled check_a0a3e8b3a550_13 e :=
  complete_iff check_a0a3e8b3a550_13 e
example : tests check_a0a3e8b3a550_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第十四条（节选）　机动车维修单位、报废机动车回收企业应当根据国家有关规定建立承修、回收登记制度。
依指定依据办理
-/
def check_618dfc6ecd17_14 : Rule := ⟨.basis, "机动车维修单位、报废机动车回收企业", "根据国家有关规定", "建立承修、回收登记制度"⟩
theorem rule_618dfc6ecd17_14 (e : Evidence) :
    review check_618dfc6ecd17_14 e = .complete ↔ fulfilled check_618dfc6ecd17_14 e :=
  complete_iff check_618dfc6ecd17_14 e
example : tests check_618dfc6ecd17_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文节选
第十二条（节选）　工程建设对国家或者省级重点保护野生动物迁徙或者洄游产生不利影响的，建设单位依法提交环境影响报告书后，应当按照国家有关规定采取相应措施保护野生动物迁徙或者洄游通道。
依指定依据办理
-/
def check_ef334dbfde52_12 : Rule := ⟨.basis, "工程建设对国家或者省级重点保护野生动物迁徙或者洄游产生不利影响的，建设单位依法提交环境影响报告书后，", "按照国家有关规定", "采取相应措施保护野生动物迁徙或者洄游通道"⟩
theorem rule_ef334dbfde52_12 (e : Evidence) :
    review check_ef334dbfde52_12 e = .complete ↔ fulfilled check_ef334dbfde52_12 e :=
  complete_iff check_ef334dbfde52_12 e
example : tests check_ef334dbfde52_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文节选
第二十一条（节选）　县级以上人民政府或者其野生动物主管部门划定的禁猎区，应当向社会公布并在禁猎区边界处设立明显标志。
社会公开
-/
def check_ef334dbfde52_21 : Rule := ⟨.publicNotice, "县级以上人民政府或者其野生动物主管部门划定的禁猎区，", "向社会", "公布并在禁猎区边界处设立明显标志"⟩
theorem rule_ef334dbfde52_21 (e : Evidence) :
    review check_ef334dbfde52_21 e = .complete ↔ fulfilled check_ef334dbfde52_21 e :=
  complete_iff check_ef334dbfde52_21 e
example : tests check_ef334dbfde52_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853e3d21374
原文节选
第九条（节选）　申请书表述不清的事项，负责人应当如实回答主管机关的询问。
如实提供
-/
def check_406dceff1c4c_9 : Rule := ⟨.truthful, "申请书表述不清的事项，负责人", "如实", "回答主管机关的询问"⟩
theorem rule_406dceff1c4c_9 (e : Evidence) :
    review check_406dceff1c4c_9 e = .complete ↔ fulfilled check_406dceff1c4c_9 e :=
  complete_iff check_406dceff1c4c_9 e
example : tests check_406dceff1c4c_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853e3d21374
原文节选
第十二条（节选）　对申请举行集会、游行、示威要求解决的具体问题，有关机关或单位应当立即派人进行协商，
立即办理
-/
def check_406dceff1c4c_12 : Rule := ⟨.time, "对申请举行集会、游行、示威要求解决的具体问题，有关机关或单位", "立即", "派人进行协商"⟩
theorem rule_406dceff1c4c_12 (e : Evidence) :
    review check_406dceff1c4c_12 e = .complete ↔ fulfilled check_406dceff1c4c_12 e :=
  complete_iff check_406dceff1c4c_12 e
example : tests check_406dceff1c4c_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776ea21420b5
原文节选
第十八条（节选）　县级以上总河长、副总河长、总湖长、副总湖长应当定期组织召开总河长、总湖长会议，
周期办理
-/
def check_87b30ca91a15_18 : Rule := ⟨.period, "县级以上总河长、副总河长、总湖长、副总湖长", "定期", "组织召开总河长、总湖长会议"⟩
theorem rule_87b30ca91a15_18 (e : Evidence) :
    review check_87b30ca91a15_18 e = .complete ↔ fulfilled check_87b30ca91a15_18 e :=
  complete_iff check_87b30ca91a15_18 e
example : tests check_87b30ca91a15_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861c53520d8
原文节选
第二十八条（节选）　国家机关、社会团体、企业、事业单位的少数民族公民参加本民族的重大节日活动，有关单位应当按照国家规定给予假期和工资福利待遇。
依指定依据办理
-/
def check_6cb481994a2c_28 : Rule := ⟨.basis, "国家机关、社会团体、企业、事业单位的少数民族公民参加本民族的重大节日活动，有关单位", "按照国家规定", "给予假期和工资福利待遇"⟩
theorem rule_6cb481994a2c_28 (e : Evidence) :
    review check_6cb481994a2c_28 e = .complete ↔ fulfilled check_6cb481994a2c_28 e :=
  complete_iff check_6cb481994a2c_28 e
example : tests check_6cb481994a2c_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第八条（节选）　发生山林权属争议时，双方当事人所在地的人民政府及其有关部门必须及时采取有效措施，
及时办理
-/
def check_a044e6e804ab_8 : Rule := ⟨.time, "发生山林权属争议时，双方当事人所在地的人民政府及其有关部门", "及时", "采取有效措施"⟩
theorem rule_a044e6e804ab_8 (e : Evidence) :
    review check_a044e6e804ab_8 e = .complete ↔ fulfilled check_a044e6e804ab_8 e :=
  complete_iff check_a044e6e804ab_8 e
example : tests check_a044e6e804ab_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第十八条（节选）　山林权属调解协议或处理决定生效后，或由当事人双方自行协商达成协议后，山林坐落地的县人民政府应当及时核发或重新核发山林权证。
及时办理
-/
def check_a044e6e804ab_18 : Rule := ⟨.time, "山林权属调解协议或处理决定生效后，或由当事人双方自行协商达成协议后，山林坐落地的县人民政府", "及时", "核发或重新核发山林权证"⟩
theorem rule_a044e6e804ab_18 (e : Evidence) :
    review check_a044e6e804ab_18 e = .complete ↔ fulfilled check_a044e6e804ab_18 e :=
  complete_iff check_a044e6e804ab_18 e
example : tests check_a044e6e804ab_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652b09ebf3ac8
原文节选
第六十一条（节选）　对在平安建设工作中成绩显著的单位、家庭和个人，统筹协调机构或者有关部门应当按照国家和本省有关规定给予表彰、奖励。
依指定依据办理
-/
def check_27be0a16f300_61 : Rule := ⟨.basis, "对在平安建设工作中成绩显著的单位、家庭和个人，统筹协调机构或者有关部门", "按照国家和本省有关规定", "给予表彰、奖励"⟩
theorem rule_27be0a16f300_61 (e : Evidence) :
    review check_27be0a16f300_61 e = .complete ↔ fulfilled check_27be0a16f300_61 e :=
  complete_iff check_27be0a16f300_61 e
example : tests check_27be0a16f300_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第二十九条（节选）　向境外提供的广播电视节目，应当按照国家有关规定向省级以上人民政府广播电视行政部门备案。
依指定依据办理
-/
def check_3c7c0a43d31e_29 : Rule := ⟨.basis, "向境外提供的广播电视节目，", "按照国家有关规定", "向省级以上人民政府广播电视行政部门备案"⟩
theorem rule_3c7c0a43d31e_29 (e : Evidence) :
    review check_3c7c0a43d31e_29 e = .complete ↔ fulfilled check_3c7c0a43d31e_29 e :=
  complete_iff check_3c7c0a43d31e_29 e
example : tests check_3c7c0a43d31e_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省庐山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d2f92e61d60dc
原文节选
第十八条（节选）　在风景区内进行新建、改建、扩建等各项建设，应当依照有关法律、法规的规定办理建设项目用地预审与选址意见书、建设用地规划许可证、建设工程规划许可证和其他审批手续。
依指定依据办理
-/
def check_7ccb75805a56_18 : Rule := ⟨.basis, "在风景区内进行新建、改建、扩建等各项建设，", "依照有关法律、法规的规定", "办理建设项目用地预审与选址意见书、建设用地规划许可证、建设工程规划许可证和其他审批手续"⟩
theorem rule_7ccb75805a56_18 (e : Evidence) :
    review check_7ccb75805a56_18 e = .complete ↔ fulfilled check_7ccb75805a56_18 e :=
  complete_iff check_7ccb75805a56_18 e
example : tests check_7ccb75805a56_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
原文节选
第三十四条（节选）　开发区应当按照国家规定对外商投资实行准入前国民待遇加负面清单的管理模式。
依指定依据办理
-/
def check_6acfc96cd556_34 : Rule := ⟨.basis, "开发区", "按照国家规定", "对外商投资实行准入前国民待遇加负面清单的管理模式"⟩
theorem rule_6acfc96cd556_34 (e : Evidence) :
    review check_6acfc96cd556_34 e = .complete ↔ fulfilled check_6acfc96cd556_34 e :=
  complete_iff check_6acfc96cd556_34 e
example : tests check_6acfc96cd556_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文节选
第二十二条（节选）　在土地利用总体规划确定的城镇建设用地范围内，经省级以上人民政府批准由县级以上人民政府组织实施的成片开发建设需要征收农民集体所有土地的，应当按照国家和省有关规定编制土地征收成片开发方案。
依指定依据办理
-/
def check_d6a105acbdd2_22 : Rule := ⟨.basis, "在土地利用总体规划确定的城镇建设用地范围内，经省级以上人民政府批准由县级以上人民政府组织实施的成片开发建设需要征收农民集体所有土地的，", "按照国家和省有关规定", "编制土地征收成片开发方案"⟩
theorem rule_d6a105acbdd2_22 (e : Evidence) :
    review check_d6a105acbdd2_22 e = .complete ↔ fulfilled check_d6a105acbdd2_22 e :=
  complete_iff check_d6a105acbdd2_22 e
example : tests check_d6a105acbdd2_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第二十八条（节选）　县级以上人民政府民政主管部门、其他有关部门或者志愿服务行业组织接到投诉、举报，应当及时调查处理；
及时办理
-/
def check_d543a621503f_28 : Rule := ⟨.time, "县级以上人民政府民政主管部门、其他有关部门或者志愿服务行业组织接到投诉、举报，", "及时", "调查处理"⟩
theorem rule_d543a621503f_28 (e : Evidence) :
    review check_d543a621503f_28 e = .complete ↔ fulfilled check_d543a621503f_28 e :=
  complete_iff check_d543a621503f_28 e
example : tests check_d543a621503f_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第三十七条（节选）　乡镇(街道)、行政村(社区)新时代文明实践所、站应当及时收集发布志愿服务需求，
及时办理
-/
def check_d543a621503f_37 : Rule := ⟨.time, "乡镇(街道)、行政村(社区)新时代文明实践所、站", "及时", "收集发布志愿服务需求"⟩
theorem rule_d543a621503f_37 (e : Evidence) :
    review check_d543a621503f_37 e = .complete ↔ fulfilled check_d543a621503f_37 e :=
  complete_iff check_d543a621503f_37 e
example : tests check_d543a621503f_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文节选
第二十条（节选）　对发现的问题，应当及时处理或者责成有关部门和单位限期整改。
及时办理
-/
def check_71cb889bf1d7_20 : Rule := ⟨.time, "对发现的问题，", "及时", "处理或者责成有关部门和单位限期整改"⟩
theorem rule_71cb889bf1d7_20 (e : Evidence) :
    review check_71cb889bf1d7_20 e = .complete ↔ fulfilled check_71cb889bf1d7_20 e :=
  complete_iff check_71cb889bf1d7_20 e
example : tests check_71cb889bf1d7_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文节选
第三十条（节选）　报刊、广播、电视和互联网等媒体，应当及时刊播抗旱信息并标明发布机构名称和发布时间。
及时办理
-/
def check_71cb889bf1d7_30 : Rule := ⟨.time, "报刊、广播、电视和互联网等媒体，", "及时", "刊播抗旱信息并标明发布机构名称和发布时间"⟩
theorem rule_71cb889bf1d7_30 (e : Evidence) :
    review check_71cb889bf1d7_30 e = .complete ↔ fulfilled check_71cb889bf1d7_30 e :=
  complete_iff check_71cb889bf1d7_30 e
example : tests check_71cb889bf1d7_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文节选
第三十一条（节选）　发生干旱灾害，县级以上人民政府民政主管部门应当及时调配救灾款物，
及时办理
-/
def check_71cb889bf1d7_31 : Rule := ⟨.time, "发生干旱灾害，县级以上人民政府民政主管部门", "及时", "调配救灾款物"⟩
theorem rule_71cb889bf1d7_31 (e : Evidence) :
    review check_71cb889bf1d7_31 e = .complete ↔ fulfilled check_71cb889bf1d7_31 e :=
  complete_iff check_71cb889bf1d7_31 e
example : tests check_71cb889bf1d7_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文节选
第三十四条（节选）　旱情缓解后，县级以上人民政府防汛抗旱指挥机构应当及时组织有关部门对干旱灾害影响、损失情况以及抗旱工作效果进行分析和评估，
及时办理
-/
def check_71cb889bf1d7_34 : Rule := ⟨.time, "旱情缓解后，县级以上人民政府防汛抗旱指挥机构", "及时", "组织有关部门对干旱灾害影响、损失情况以及抗旱工作效果进行分析和评估"⟩
theorem rule_71cb889bf1d7_34 (e : Evidence) :
    review check_71cb889bf1d7_34 e = .complete ↔ fulfilled check_71cb889bf1d7_34 e :=
  complete_iff check_71cb889bf1d7_34 e
example : tests check_71cb889bf1d7_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第九条（节选）　设立行政事业性收费项目和确定收费标准，执收单位应当按照国家有关规定向省人民政府财政主管部门、发展改革主管部门提出书面申请，
依指定依据办理
-/
def check_1034aad14dff_9 : Rule := ⟨.basis, "设立行政事业性收费项目和确定收费标准，执收单位", "按照国家有关规定", "向省人民政府财政主管部门、发展改革主管部门提出书面申请"⟩
theorem rule_1034aad14dff_9 (e : Evidence) :
    review check_1034aad14dff_9 e = .complete ↔ fulfilled check_1034aad14dff_9 e :=
  complete_iff check_1034aad14dff_9 e
example : tests check_1034aad14dff_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第十一条（节选）　省人民政府及其财政主管部门、发展改革主管部门应当定期对本省设立的行政事业性收费项目执收情况进行分析评价，
周期办理
-/
def check_1034aad14dff_11 : Rule := ⟨.period, "省人民政府及其财政主管部门、发展改革主管部门", "定期", "对本省设立的行政事业性收费项目执收情况进行分析评价"⟩
theorem rule_1034aad14dff_11 (e : Evidence) :
    review check_1034aad14dff_11 e = .complete ↔ fulfilled check_1034aad14dff_11 e :=
  complete_iff check_1034aad14dff_11 e
example : tests check_1034aad14dff_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第二十条（节选）　依法属于国家所有的无主财物、依法没收的非法财物以及违法所得的处理、处置收入，应当及时上缴国库。
及时办理
-/
def check_1034aad14dff_20 : Rule := ⟨.time, "依法属于国家所有的无主财物、依法没收的非法财物以及违法所得的处理、处置收入，", "及时", "上缴国库"⟩
theorem rule_1034aad14dff_20 (e : Evidence) :
    review check_1034aad14dff_20 e = .complete ↔ fulfilled check_1034aad14dff_20 e :=
  complete_iff check_1034aad14dff_20 e
example : tests check_1034aad14dff_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省数据应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73064dba1244
原文节选
第二十五条（节选）　省人民政府数据主管、工业和信息化、科技等部门应当会同有关部门制定政策，
会同办理
-/
def check_bd71bb2d39e5_25 : Rule := ⟨.joint, "省人民政府数据主管、工业和信息化、科技等部门", "会同有关部门", "制定政策"⟩
theorem rule_bd71bb2d39e5_25 (e : Evidence) :
    review check_bd71bb2d39e5_25 e = .complete ↔ fulfilled check_bd71bb2d39e5_25 e :=
  complete_iff check_bd71bb2d39e5_25 e
example : tests check_bd71bb2d39e5_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第二十四条（节选）　县级以上人民政府文化和旅游主管部门应当会同相关部门建立待开发的旅游建设项目库，
会同办理
-/
def check_d2e73a7c2a80_24 : Rule := ⟨.joint, "县级以上人民政府文化和旅游主管部门", "会同相关部门", "建立待开发的旅游建设项目库"⟩
theorem rule_d2e73a7c2a80_24 (e : Evidence) :
    review check_d2e73a7c2a80_24 e = .complete ↔ fulfilled check_d2e73a7c2a80_24 e :=
  complete_iff check_d2e73a7c2a80_24 e
example : tests check_d2e73a7c2a80_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第四十四条（节选）　旅游景区应当定期公布景区主管部门核定的最大承载量，
周期办理
-/
def check_d2e73a7c2a80_44 : Rule := ⟨.period, "旅游景区", "定期", "公布景区主管部门核定的最大承载量"⟩
theorem rule_d2e73a7c2a80_44 (e : Evidence) :
    review check_d2e73a7c2a80_44 e = .complete ↔ fulfilled check_d2e73a7c2a80_44 e :=
  complete_iff check_d2e73a7c2a80_44 e
example : tests check_d2e73a7c2a80_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第五十八条（节选）　突发事件或者旅游安全事故发生后，旅游经营者及旅游从业人员应当立即采取必要的救援和处置措施，
立即办理
-/
def check_d2e73a7c2a80_58 : Rule := ⟨.time, "突发事件或者旅游安全事故发生后，旅游经营者及旅游从业人员", "立即", "采取必要的救援和处置措施"⟩
theorem rule_d2e73a7c2a80_58 (e : Evidence) :
    review check_d2e73a7c2a80_58 e = .complete ↔ fulfilled check_d2e73a7c2a80_58 e :=
  complete_iff check_d2e73a7c2a80_58 e
example : tests check_d2e73a7c2a80_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第二十条（节选）　旅游景区经营者应当定期对景区内的游览设施进行安全检查并做好检查记录，
周期办理
-/
def check_eaf6eb99cbef_20 : Rule := ⟨.period, "旅游景区经营者", "定期", "对景区内的游览设施进行安全检查并做好检查记录"⟩
theorem rule_eaf6eb99cbef_20 (e : Evidence) :
    review check_eaf6eb99cbef_20 e = .complete ↔ fulfilled check_eaf6eb99cbef_20 e :=
  complete_iff check_eaf6eb99cbef_20 e
example : tests check_eaf6eb99cbef_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第三十条（节选）　研学旅行主办者、承办者和供应者应当按照国家有关规定制定安全管理制度，
依指定依据办理
-/
def check_eaf6eb99cbef_30 : Rule := ⟨.basis, "研学旅行主办者、承办者和供应者", "按照国家有关规定", "制定安全管理制度"⟩
theorem rule_eaf6eb99cbef_30 (e : Evidence) :
    review check_eaf6eb99cbef_30 e = .complete ↔ fulfilled check_eaf6eb99cbef_30 e :=
  complete_iff check_eaf6eb99cbef_30 e
example : tests check_eaf6eb99cbef_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第十九条（节选）　无线电台（站）终止使用的，应当及时向省无线电管理机构办理注销手续，
及时办理
-/
def check_7afb6123e475_19 : Rule := ⟨.time, "无线电台（站）终止使用的，", "及时", "向省无线电管理机构办理注销手续"⟩
theorem rule_7afb6123e475_19 (e : Evidence) :
    review check_7afb6123e475_19 e = .complete ↔ fulfilled check_7afb6123e475_19 e :=
  complete_iff check_7afb6123e475_19 e
example : tests check_7afb6123e475_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第二十一条（节选）　设置、使用无线电台（站）的单位或者个人，应当定期对相关设备进行维护和管理，
周期办理
-/
def check_7afb6123e475_21 : Rule := ⟨.period, "设置、使用无线电台（站）的单位或者个人，", "定期", "对相关设备进行维护和管理"⟩
theorem rule_7afb6123e475_21 (e : Evidence) :
    review check_7afb6123e475_21 e = .complete ↔ fulfilled check_7afb6123e475_21 e :=
  complete_iff check_7afb6123e475_21 e
example : tests check_7afb6123e475_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第四十二条（节选）　无线电管理机构应当会同科技、教育等部门建立和完善无线电科普教育基地，
会同办理
-/
def check_7afb6123e475_42 : Rule := ⟨.joint, "无线电管理机构", "会同科技、教育等部门", "建立和完善无线电科普教育基地"⟩
theorem rule_7afb6123e475_42 (e : Evidence) :
    review check_7afb6123e475_42 e = .complete ↔ fulfilled check_7afb6123e475_42 e :=
  complete_iff check_7afb6123e475_42 e
example : tests check_7afb6123e475_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第四十三条（节选）　省、设区的市人民检察院应当定期发布本行政区域无障碍环境建设检察建议、公益诉讼的典型案例，
周期办理
-/
def check_5a223fca4f85_43 : Rule := ⟨.period, "省、设区的市人民检察院", "定期", "发布本行政区域无障碍环境建设检察建议、公益诉讼的典型案例"⟩
theorem rule_5a223fca4f85_43 (e : Evidence) :
    review check_5a223fca4f85_43 e = .complete ↔ fulfilled check_5a223fca4f85_43 e :=
  complete_iff check_5a223fca4f85_43 e
example : tests check_5a223fca4f85_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第十九条（节选）　遇有突发事件，应当及时启动应急预案，
及时办理
-/
def check_83579ad42747_19 : Rule := ⟨.time, "遇有突发事件，", "及时", "启动应急预案"⟩
theorem rule_83579ad42747_19 (e : Evidence) :
    review check_83579ad42747_19 e = .complete ↔ fulfilled check_83579ad42747_19 e :=
  complete_iff check_83579ad42747_19 e
example : tests check_83579ad42747_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第二十二条（节选）　学校、幼儿园发现未成年人遭受性侵害、性骚扰的，应当立即制止并采取保护措施，
立即办理
-/
def check_83579ad42747_22 : Rule := ⟨.time, "学校、幼儿园发现未成年人遭受性侵害、性骚扰的，", "立即", "制止并采取保护措施"⟩
theorem rule_83579ad42747_22 (e : Evidence) :
    review check_83579ad42747_22 e = .complete ↔ fulfilled check_83579ad42747_22 e :=
  complete_iff check_83579ad42747_22 e
example : tests check_83579ad42747_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第二十五条（节选）　对有不良行为或者轻微违法行为的未成年人，应当如实告知其父母或者其他监护人，
如实提供
-/
def check_83579ad42747_25 : Rule := ⟨.truthful, "对有不良行为或者轻微违法行为的未成年人，", "如实", "告知其父母或者其他监护人"⟩
theorem rule_83579ad42747_25 (e : Evidence) :
    review check_83579ad42747_25 e = .complete ↔ fulfilled check_83579ad42747_25 e :=
  complete_iff check_83579ad42747_25 e
example : tests check_83579ad42747_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第二十九条（节选）　公共文化设施及相关服务项目，应当按照国家和本省有关规定对未成年人免费或者优惠开放。
依指定依据办理
-/
def check_83579ad42747_29 : Rule := ⟨.basis, "公共文化设施及相关服务项目，", "按照国家和本省有关规定", "对未成年人免费或者优惠开放"⟩
theorem rule_83579ad42747_29 (e : Evidence) :
    review check_83579ad42747_29 e = .complete ↔ fulfilled check_83579ad42747_29 e :=
  complete_iff check_83579ad42747_29 e
example : tests check_83579ad42747_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第三十一条（节选）　经营管理单位或者个人应当定期对可能危及未成年人人身安全的游乐设施进行维护，
周期办理
-/
def check_83579ad42747_31 : Rule := ⟨.period, "经营管理单位或者个人", "定期", "对可能危及未成年人人身安全的游乐设施进行维护"⟩
theorem rule_83579ad42747_31 (e : Evidence) :
    review check_83579ad42747_31 e = .complete ↔ fulfilled check_83579ad42747_31 e :=
  complete_iff check_83579ad42747_31 e
example : tests check_83579ad42747_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第三十四条（节选）　发现有违法犯罪嫌疑的，应当立即向公安机关报告，
立即办理
-/
def check_83579ad42747_34 : Rule := ⟨.time, "发现有违法犯罪嫌疑的，", "立即", "向公安机关报告"⟩
theorem rule_83579ad42747_34 (e : Evidence) :
    review check_83579ad42747_34 e = .complete ↔ fulfilled check_83579ad42747_34 e :=
  complete_iff check_83579ad42747_34 e
example : tests check_83579ad42747_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第六十七条（节选）　学校、幼儿园、医疗机构、社会工作服务机构、社会救助管理机构、福利机构及其工作人员，发现未成年人脱离监护单独居住生活或者失踪、监护人丧失监护能力或者不履行监护职责、遭受或者疑似遭受家庭暴力、意外伤害或者不法侵害等情况，应当立即向公安、民政、教育等部门报告。
立即办理
-/
def check_83579ad42747_67 : Rule := ⟨.time, "学校、幼儿园、医疗机构、社会工作服务机构、社会救助管理机构、福利机构及其工作人员，发现未成年人脱离监护单独居住生活或者失踪、监护人丧失监护能力或者不履行监护职责、遭受或者疑似遭受家庭暴力、意外伤害或者不法侵害等情况，", "立即", "向公安、民政、教育等部门报告"⟩
theorem rule_83579ad42747_67 (e : Evidence) :
    review check_83579ad42747_67 e = .complete ↔ fulfilled check_83579ad42747_67 e :=
  complete_iff check_83579ad42747_67 e
example : tests check_83579ad42747_67 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第六十八条（节选）　公安、民政等部门接到报告后，应当立即进行调查核实和应急处置，
立即办理
-/
def check_83579ad42747_68 : Rule := ⟨.time, "公安、民政等部门接到报告后，", "立即", "进行调查核实和应急处置"⟩
theorem rule_83579ad42747_68 (e : Evidence) :
    review check_83579ad42747_68 e = .complete ↔ fulfilled check_83579ad42747_68 e :=
  complete_iff check_83579ad42747_68 e
example : tests check_83579ad42747_68 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文节选
第八条（节选）　本省执行的机动车排气污染物排放标准，应当向社会公告后实施。
社会公开
-/
def check_3ba297b75882_8 : Rule := ⟨.publicNotice, "本省执行的机动车排气污染物排放标准，", "向社会", "公告后实施"⟩
theorem rule_3ba297b75882_8 (e : Evidence) :
    review check_3ba297b75882_8 e = .complete ↔ fulfilled check_3ba297b75882_8 e :=
  complete_iff check_3ba297b75882_8 e
example : tests check_3ba297b75882_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文节选
第二十一条（节选）　省人民政府生态环境主管部门应当向社会公告机动车环保检验机构名录。
社会公开
-/
def check_3ba297b75882_21 : Rule := ⟨.publicNotice, "省人民政府生态环境主管部门", "向社会", "公告机动车环保检验机构名录"⟩
theorem rule_3ba297b75882_21 (e : Evidence) :
    review check_3ba297b75882_21 e = .complete ↔ fulfilled check_3ba297b75882_21 e :=
  complete_iff check_3ba297b75882_21 e
example : tests check_3ba297b75882_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
原文节选
第二十七条（节选）　对新发现的林业有害生物，所在地林业防治机构应当及时调查核实，
及时办理
-/
def check_bbfd0346473f_27 : Rule := ⟨.time, "对新发现的林业有害生物，所在地林业防治机构", "及时", "调查核实"⟩
theorem rule_bbfd0346473f_27 (e : Evidence) :
    review check_bbfd0346473f_27 e = .complete ↔ fulfilled check_bbfd0346473f_27 e :=
  complete_iff check_bbfd0346473f_27 e
example : tests check_bbfd0346473f_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第十六条（节选）　单位内设机构或者工作职能发生重大变化时，应当及时调整归档范围和档案保管期限，
及时办理
-/
def check_df63097d177b_16 : Rule := ⟨.time, "单位内设机构或者工作职能发生重大变化时，", "及时", "调整归档范围和档案保管期限"⟩
theorem rule_df63097d177b_16 (e : Evidence) :
    review check_df63097d177b_16 e = .complete ↔ fulfilled check_df63097d177b_16 e :=
  complete_iff check_df63097d177b_16 e
example : tests check_df63097d177b_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第二十一条（节选）　城市建设档案应当按照国家有关规定向城建档案管理部门移交。
依指定依据办理
-/
def check_df63097d177b_21 : Rule := ⟨.basis, "城市建设档案", "按照国家有关规定", "向城建档案管理部门移交"⟩
theorem rule_df63097d177b_21 (e : Evidence) :
    review check_df63097d177b_21 e = .complete ↔ fulfilled check_df63097d177b_21 e :=
  complete_iff check_df63097d177b_21 e
example : tests check_df63097d177b_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第二十二条（节选）　机关、团体、企业事业单位和其他组织应当按照国家有关规定加强民生、政务、经济、文化、人事等各类专业档案的管理。
依指定依据办理
-/
def check_df63097d177b_22 : Rule := ⟨.basis, "机关、团体、企业事业单位和其他组织", "按照国家有关规定", "加强民生、政务、经济、文化、人事等各类专业档案的管理"⟩
theorem rule_df63097d177b_22 (e : Evidence) :
    review check_df63097d177b_22 e = .complete ↔ fulfilled check_df63097d177b_22 e :=
  complete_iff check_df63097d177b_22 e
example : tests check_df63097d177b_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第二十七条（节选）　机关、团体、企业事业单位和其他组织应当定期对本单位保管期限届满的档案进行鉴定，
周期办理
-/
def check_df63097d177b_27 : Rule := ⟨.period, "机关、团体、企业事业单位和其他组织", "定期", "对本单位保管期限届满的档案进行鉴定"⟩
theorem rule_df63097d177b_27 (e : Evidence) :
    review check_df63097d177b_27 e = .complete ↔ fulfilled check_df63097d177b_27 e :=
  complete_iff check_df63097d177b_27 e
example : tests check_df63097d177b_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第三十四条（节选）　档案馆应当依照法律、行政法规和国家有关规定制定档案利用的具体办法，
依指定依据办理
-/
def check_df63097d177b_34 : Rule := ⟨.basis, "档案馆", "依照法律、行政法规和国家有关规定", "制定档案利用的具体办法"⟩
theorem rule_df63097d177b_34 (e : Evidence) :
    review check_df63097d177b_34 e = .complete ↔ fulfilled check_df63097d177b_34 e :=
  complete_iff check_df63097d177b_34 e
example : tests check_df63097d177b_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文节选
第二十六条（节选）　发现林业有害生物危害严重的，应当立即报告县级以上人民政府林业主管部门，
立即办理
-/
def check_afc61c98027f_26 : Rule := ⟨.time, "发现林业有害生物危害严重的，", "立即", "报告县级以上人民政府林业主管部门"⟩
theorem rule_afc61c98027f_26 (e : Evidence) :
    review check_afc61c98027f_26 e = .complete ↔ fulfilled check_afc61c98027f_26 e :=
  complete_iff check_afc61c98027f_26 e
example : tests check_afc61c98027f_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第十二条（节选）　林业产权交易中心和木竹及林产品交易市场应当及时发布有关信息，
及时办理
-/
def check_793c1186639c_12 : Rule := ⟨.time, "林业产权交易中心和木竹及林产品交易市场", "及时", "发布有关信息"⟩
theorem rule_793c1186639c_12 (e : Evidence) :
    review check_793c1186639c_12 e = .complete ↔ fulfilled check_793c1186639c_12 e :=
  complete_iff check_793c1186639c_12 e
example : tests check_793c1186639c_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第三十三条（节选）　森林火灾扑灭后，当地人民政府林业主管部门应当及时对森林火灾的有关情况建立档案，
及时办理
-/
def check_06fceebdb4c2_33 : Rule := ⟨.time, "森林火灾扑灭后，当地人民政府林业主管部门", "及时", "对森林火灾的有关情况建立档案"⟩
theorem rule_06fceebdb4c2_33 (e : Evidence) :
    review check_06fceebdb4c2_33 e = .complete ↔ fulfilled check_06fceebdb4c2_33 e :=
  complete_iff check_06fceebdb4c2_33 e
example : tests check_06fceebdb4c2_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第十九条（节选）　施工结束后，应当及时清理场地，
及时办理
-/
def check_48e7f3ed55fa_19 : Rule := ⟨.time, "施工结束后，", "及时", "清理场地"⟩
theorem rule_48e7f3ed55fa_19 (e : Evidence) :
    review check_48e7f3ed55fa_19 e = .complete ↔ fulfilled check_48e7f3ed55fa_19 e :=
  complete_iff check_48e7f3ed55fa_19 e
example : tests check_48e7f3ed55fa_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第五十条（节选）　武夷山国家公园管理机构应当会同有关部门建立完善志愿服务机制，
会同办理
-/
def check_48e7f3ed55fa_50 : Rule := ⟨.joint, "武夷山国家公园管理机构", "会同有关部门", "建立完善志愿服务机制"⟩
theorem rule_48e7f3ed55fa_50 (e : Evidence) :
    review check_48e7f3ed55fa_50 e = .complete ↔ fulfilled check_48e7f3ed55fa_50 e :=
  complete_iff check_48e7f3ed55fa_50 e
example : tests check_48e7f3ed55fa_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第七条（节选）　申请筹备设立、正式设立民办学校，举办者应当按照《中华人民共和国民办教育促进法》的规定向审批机关提交有关材料。
依指定依据办理
-/
def check_f367c1328ca0_7 : Rule := ⟨.basis, "申请筹备设立、正式设立民办学校，举办者", "按照《中华人民共和国民办教育促进法》的规定", "向审批机关提交有关材料"⟩
theorem rule_f367c1328ca0_7 (e : Evidence) :
    review check_f367c1328ca0_7 e = .complete ↔ fulfilled check_f367c1328ca0_7 e :=
  complete_iff check_f367c1328ca0_7 e
example : tests check_f367c1328ca0_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第三十二条（节选）　对符合科技创新、成果转化、人才引进、标准制定等方面条件的民营经济组织，县级以上人民政府应当按照法律法规以及国家和省有关规定给予奖励或者资助。
依指定依据办理
-/
def check_5d38638ae8f6_32 : Rule := ⟨.basis, "对符合科技创新、成果转化、人才引进、标准制定等方面条件的民营经济组织，县级以上人民政府", "按照法律法规以及国家和省有关规定", "给予奖励或者资助"⟩
theorem rule_5d38638ae8f6_32 (e : Evidence) :
    review check_5d38638ae8f6_32 e = .complete ↔ fulfilled check_5d38638ae8f6_32 e :=
  complete_iff check_5d38638ae8f6_32 e
example : tests check_5d38638ae8f6_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第四十七条（节选）　对于虚假或者失实的报道，相关新闻媒体应当及时澄清、消除影响。
及时办理
-/
def check_5d38638ae8f6_47 : Rule := ⟨.time, "对于虚假或者失实的报道，相关新闻媒体", "及时", "澄清、消除影响"⟩
theorem rule_5d38638ae8f6_47 (e : Evidence) :
    review check_5d38638ae8f6_47 e = .complete ↔ fulfilled check_5d38638ae8f6_47 e :=
  complete_iff check_5d38638ae8f6_47 e
example : tests check_5d38638ae8f6_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183776ca66a3d78
原文节选
第三十五条（节选）　发生或者可能发生严重气象灾害危险区域的当地人民政府、村（居）民委员会和企业、学校、医院等单位，应当及时动员并组织受到灾害威胁的人员转移、疏散。
及时办理
-/
def check_161f3c56700e_35 : Rule := ⟨.time, "发生或者可能发生严重气象灾害危险区域的当地人民政府、村（居）民委员会和企业、学校、医院等单位，", "及时", "动员并组织受到灾害威胁的人员转移、疏散"⟩
theorem rule_161f3c56700e_35 (e : Evidence) :
    review check_161f3c56700e_35 e = .complete ↔ fulfilled check_161f3c56700e_35 e :=
  complete_iff check_161f3c56700e_35 e
example : tests check_161f3c56700e_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca441e743feb
原文节选
第十一条（节选）　发现其他安全隐患，应当及时通报有关部门处理。
及时办理
-/
def check_a45a8e9afb35_11 : Rule := ⟨.time, "发现其他安全隐患，", "及时", "通报有关部门处理"⟩
theorem rule_a45a8e9afb35_11 (e : Evidence) :
    review check_a45a8e9afb35_11 e = .complete ↔ fulfilled check_a45a8e9afb35_11 e :=
  complete_iff check_a45a8e9afb35_11 e
example : tests check_a45a8e9afb35_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca441e743feb
原文节选
第十六条（节选）　公安机关应当及时派员进行指导、监督和检查。
及时办理
-/
def check_a45a8e9afb35_16 : Rule := ⟨.time, "公安机关", "及时", "派员进行指导、监督和检查"⟩
theorem rule_a45a8e9afb35_16 (e : Evidence) :
    review check_a45a8e9afb35_16 e = .complete ↔ fulfilled check_a45a8e9afb35_16 e :=
  complete_iff check_a45a8e9afb35_16 e
example : tests check_a45a8e9afb35_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第四十四条（节选）　船舶、浮动设施发生水上交通事故，其所有人或者经营人应当及时向所在地设区的市交通运输综合执法机构及其他负有安全监督管理职责的部门报告；
及时办理
-/
def check_44737141bb83_44 : Rule := ⟨.time, "船舶、浮动设施发生水上交通事故，其所有人或者经营人", "及时", "向所在地设区的市交通运输综合执法机构及其他负有安全监督管理职责的部门报告"⟩
theorem rule_44737141bb83_44 (e : Evidence) :
    review check_44737141bb83_44 e = .complete ↔ fulfilled check_44737141bb83_44 e :=
  complete_iff check_44737141bb83_44 e
example : tests check_44737141bb83_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文节选
第二十四条（节选）　测绘项目实施所使用的测绘仪器和设备应当按照国家有关规定进行检定、校准。
依指定依据办理
-/
def check_7233263cad29_24 : Rule := ⟨.basis, "测绘项目实施所使用的测绘仪器和设备", "按照国家有关规定", "进行检定、校准"⟩
theorem rule_7233263cad29_24 (e : Evidence) :
    review check_7233263cad29_24 e = .complete ↔ fulfilled check_7233263cad29_24 e :=
  complete_iff check_7233263cad29_24 e
example : tests check_7233263cad29_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文节选
第三十六条（节选）　保管单位和保管人员发现永久性测量标志、卫星导航定位基准站、仪器检定场专用测量标志有被损毁或者移动的情况时，应当及时报告当地乡级人民政府，
及时办理
-/
def check_7233263cad29_36 : Rule := ⟨.time, "保管单位和保管人员发现永久性测量标志、卫星导航定位基准站、仪器检定场专用测量标志有被损毁或者移动的情况时，", "及时", "报告当地乡级人民政府"⟩
theorem rule_7233263cad29_36 (e : Evidence) :
    review check_7233263cad29_36 e = .complete ↔ fulfilled check_7233263cad29_36 e :=
  complete_iff check_7233263cad29_36 e
example : tests check_7233263cad29_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第五十七条（节选）　国家综合性消防救援队、专职消防救援队、综合性应急救援队实行二十四小时值勤，接到火警后必须立即赶赴火灾现场，
立即办理
-/
def check_af7a4912421b_57 : Rule := ⟨.time, "国家综合性消防救援队、专职消防救援队、综合性应急救援队实行二十四小时值勤，接到火警后", "立即", "赶赴火灾现场"⟩
theorem rule_af7a4912421b_57 (e : Evidence) :
    review check_af7a4912421b_57 e = .complete ↔ fulfilled check_af7a4912421b_57 e :=
  complete_iff check_af7a4912421b_57 e
example : tests check_af7a4912421b_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第九条（节选）　在渔业生产、渔业资源保护、水产品质量安全、渔业科学技术研究和推广、渔业监督管理等方面作出显著成绩的单位和个人，县级以上人民政府应当按照有关规定给予表彰、奖励。
依指定依据办理
-/
def check_1aa3b7c3a431_9 : Rule := ⟨.basis, "在渔业生产、渔业资源保护、水产品质量安全、渔业科学技术研究和推广、渔业监督管理等方面作出显著成绩的单位和个人，县级以上人民政府", "按照有关规定", "给予表彰、奖励"⟩
theorem rule_1aa3b7c3a431_9 (e : Evidence) :
    review check_1aa3b7c3a431_9 e = .complete ↔ fulfilled check_1aa3b7c3a431_9 e :=
  complete_iff check_1aa3b7c3a431_9 e
example : tests check_1aa3b7c3a431_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第二十五条（节选）　县级以上人民政府自然资源主管部门应当定期组织有关部门开展湿地资源调查；
周期办理
-/
def check_017f367cf7cb_25 : Rule := ⟨.period, "县级以上人民政府自然资源主管部门", "定期", "组织有关部门开展湿地资源调查"⟩
theorem rule_017f367cf7cb_25 (e : Evidence) :
    review check_017f367cf7cb_25 e = .complete ↔ fulfilled check_017f367cf7cb_25 e :=
  complete_iff check_017f367cf7cb_25 e
example : tests check_017f367cf7cb_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a1a8934f455c
原文节选
第十四条（节选）　二次供水管理单位应当定期对二次供水设施进行清洗消毒和卫生维护，
周期办理
-/
def check_980be898e706_14 : Rule := ⟨.period, "二次供水管理单位", "定期", "对二次供水设施进行清洗消毒和卫生维护"⟩
theorem rule_980be898e706_14 (e : Evidence) :
    review check_980be898e706_14 e = .complete ↔ fulfilled check_980be898e706_14 e :=
  complete_iff check_980be898e706_14 e
example : tests check_980be898e706_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第十五条（节选）　直接向环境排放污染物的排污单位，应当依照国务院《排污费征收使用管理条例》的规定缴纳排污费。
依指定依据办理
-/
def check_d9d8aef24565_15 : Rule := ⟨.basis, "直接向环境排放污染物的排污单位，", "依照国务院《排污费征收使用管理条例》的规定", "缴纳排污费"⟩
theorem rule_d9d8aef24565_15 (e : Evidence) :
    review check_d9d8aef24565_15 e = .complete ↔ fulfilled check_d9d8aef24565_15 e :=
  complete_iff check_d9d8aef24565_15 e
example : tests check_d9d8aef24565_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第四十七条（节选）　产生危险废物的单位，应当按照国家有关规定处置危险废物；
依指定依据办理
-/
def check_d9d8aef24565_47 : Rule := ⟨.basis, "产生危险废物的单位，", "按照国家有关规定", "处置危险废物"⟩
theorem rule_d9d8aef24565_47 (e : Evidence) :
    review check_d9d8aef24565_47 e = .complete ↔ fulfilled check_d9d8aef24565_47 e :=
  complete_iff check_d9d8aef24565_47 e
example : tests check_d9d8aef24565_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第二十六条（节选）　商品零售场所开办单位、电子商务平台企业和快递企业、外卖企业应当按照国家有关规定向商务、邮政管理等部门报告塑料袋等一次性塑料制品的使用、回收情况。
依指定依据办理
-/
def check_65e1f07e5d9b_26 : Rule := ⟨.basis, "商品零售场所开办单位、电子商务平台企业和快递企业、外卖企业", "按照国家有关规定", "向商务、邮政管理等部门报告塑料袋等一次性塑料制品的使用、回收情况"⟩
theorem rule_65e1f07e5d9b_26 (e : Evidence) :
    review check_65e1f07e5d9b_26 e = .complete ↔ fulfilled check_65e1f07e5d9b_26 e :=
  complete_iff check_65e1f07e5d9b_26 e
example : tests check_65e1f07e5d9b_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第三十三条（节选）　生活垃圾收集、运输单位发现投放管理责任人交运的生活垃圾不符合分类要求的，应当及时告知该责任人，
及时办理
-/
def check_65e1f07e5d9b_33 : Rule := ⟨.time, "生活垃圾收集、运输单位发现投放管理责任人交运的生活垃圾不符合分类要求的，", "及时", "告知该责任人"⟩
theorem rule_65e1f07e5d9b_33 (e : Evidence) :
    review check_65e1f07e5d9b_33 e = .complete ↔ fulfilled check_65e1f07e5d9b_33 e :=
  complete_iff check_65e1f07e5d9b_33 e
example : tests check_65e1f07e5d9b_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文节选
第十二条（节选）　省通信管理机构应当按照国家有关规定对本省的电信网码号资源实施统一管理。
依指定依据办理
-/
def check_e12f1ac97a7b_12 : Rule := ⟨.basis, "省通信管理机构", "按照国家有关规定", "对本省的电信网码号资源实施统一管理"⟩
theorem rule_e12f1ac97a7b_12 (e : Evidence) :
    review check_e12f1ac97a7b_12 e = .complete ↔ fulfilled check_e12f1ac97a7b_12 e :=
  complete_iff check_e12f1ac97a7b_12 e
example : tests check_e12f1ac97a7b_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文节选
第二十六条（节选）　移动通信基站、铁塔、地下管道、光缆、杆路等电信设施建设需要占用土地的，应当依照有关法律、法规的规定办理相关手续，
依指定依据办理
-/
def check_e12f1ac97a7b_26 : Rule := ⟨.basis, "移动通信基站、铁塔、地下管道、光缆、杆路等电信设施建设需要占用土地的，", "依照有关法律、法规的规定", "办理相关手续"⟩
theorem rule_e12f1ac97a7b_26 (e : Evidence) :
    review check_e12f1ac97a7b_26 e = .complete ↔ fulfilled check_e12f1ac97a7b_26 e :=
  complete_iff check_e12f1ac97a7b_26 e
example : tests check_e12f1ac97a7b_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文节选
第三十五条（节选）　电信用户产生超出前三个月平均电信费用五倍以上的异常电信费用时，电信业务经营者应当立即告知电信用户，
立即办理
-/
def check_e12f1ac97a7b_35 : Rule := ⟨.time, "电信用户产生超出前三个月平均电信费用五倍以上的异常电信费用时，电信业务经营者", "立即", "告知电信用户"⟩
theorem rule_e12f1ac97a7b_35 (e : Evidence) :
    review check_e12f1ac97a7b_35 e = .complete ↔ fulfilled check_e12f1ac97a7b_35 e :=
  complete_iff check_e12f1ac97a7b_35 e
example : tests check_e12f1ac97a7b_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文节选
第三十六条（节选）　电信业务经营者应当定期委托有资质的第三方检测机构对计费系统进行检测，
周期办理
-/
def check_e12f1ac97a7b_36 : Rule := ⟨.period, "电信业务经营者", "定期", "委托有资质的第三方检测机构对计费系统进行检测"⟩
theorem rule_e12f1ac97a7b_36 (e : Evidence) :
    review check_e12f1ac97a7b_36 e = .complete ↔ fulfilled check_e12f1ac97a7b_36 e :=
  complete_iff check_e12f1ac97a7b_36 e
example : tests check_e12f1ac97a7b_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd44f06946a1f
原文节选
第十四条（节选）　县级以上人民政府住房城乡建设主管部门应当会同有关部门推进既有居民住宅小区电动自行车停放场所和充电设施的建设，
会同办理
-/
def check_f06651661462_14 : Rule := ⟨.joint, "县级以上人民政府住房城乡建设主管部门", "会同有关部门", "推进既有居民住宅小区电动自行车停放场所和充电设施的建设"⟩
theorem rule_f06651661462_14 (e : Evidence) :
    review check_f06651661462_14 e = .complete ↔ fulfilled check_f06651661462_14 e :=
  complete_iff check_f06651661462_14 e
example : tests check_f06651661462_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd44f06946a1f
原文节选
第二十一条（节选）　电动自行车火灾事故造成人员死亡、较大经济损失或者较大社会影响的，县级以上人民政府消防救援机构应当会同有关部门按照相关规定实施溯源调查，
会同办理
-/
def check_f06651661462_21 : Rule := ⟨.joint, "电动自行车火灾事故造成人员死亡、较大经济损失或者较大社会影响的，县级以上人民政府消防救援机构", "会同有关部门", "按照相关规定实施溯源调查"⟩
theorem rule_f06651661462_21 (e : Evidence) :
    review check_f06651661462_21 e = .complete ↔ fulfilled check_f06651661462_21 e :=
  complete_iff check_f06651661462_21 e
example : tests check_f06651661462_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第二十三条（节选）　对可能引起治安、刑事案件的纠纷，还应当及时向当地公安机关报告。
及时办理
-/
def check_0c592052d1b8_23 : Rule := ⟨.time, "对可能引起治安、刑事案件的纠纷，还", "及时", "向当地公安机关报告"⟩
theorem rule_0c592052d1b8_23 (e : Evidence) :
    review check_0c592052d1b8_23 e = .complete ↔ fulfilled check_0c592052d1b8_23 e :=
  complete_iff check_0c592052d1b8_23 e
example : tests check_0c592052d1b8_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第二十四条（节选）　县级以上人民政府各部门对排查中发现的矛盾纠纷，应当及时进行社会风险评估；
及时办理
-/
def check_0c592052d1b8_24 : Rule := ⟨.time, "县级以上人民政府各部门对排查中发现的矛盾纠纷，", "及时", "进行社会风险评估"⟩
theorem rule_0c592052d1b8_24 (e : Evidence) :
    review check_0c592052d1b8_24 e = .complete ↔ fulfilled check_0c592052d1b8_24 e :=
  complete_iff check_0c592052d1b8_24 e
example : tests check_0c592052d1b8_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第二十五条（节选）　社会稳定风险评估报告及决策情况应当及时报同级平安建设统筹协调机构。
及时办理
-/
def check_0c592052d1b8_25 : Rule := ⟨.time, "社会稳定风险评估报告及决策情况", "及时", "报同级平安建设统筹协调机构"⟩
theorem rule_0c592052d1b8_25 (e : Evidence) :
    review check_0c592052d1b8_25 e = .complete ↔ fulfilled check_0c592052d1b8_25 e :=
  complete_iff check_0c592052d1b8_25 e
example : tests check_0c592052d1b8_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第三条（节选）　勘查、开采矿产资源，探矿权人、采矿权人应当按照国家规定缴纳相关税费。
依指定依据办理
-/
def check_bf45389dc0e3_3 : Rule := ⟨.basis, "勘查、开采矿产资源，探矿权人、采矿权人", "按照国家规定", "缴纳相关税费"⟩
theorem rule_bf45389dc0e3_3 (e : Evidence) :
    review check_bf45389dc0e3_3 e = .complete ↔ fulfilled check_bf45389dc0e3_3 e :=
  complete_iff check_bf45389dc0e3_3 e
example : tests check_bf45389dc0e3_3 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
