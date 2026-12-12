import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《白城市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b4b7fc526e
原文节选
第九条（节选）　市、县（市、区）人民政府旅游主管部门应当会同有关部门编制乡村旅游发展规划，
会同办理
-/
def check_35e5170346a1_9 : Rule := ⟨.joint, "市、县（市、区）人民政府旅游主管部门", "会同有关部门", "编制乡村旅游发展规划"⟩
theorem rule_35e5170346a1_9 (e : Evidence) :
    review check_35e5170346a1_9 e = .complete ↔ fulfilled check_35e5170346a1_9 e :=
  complete_iff check_35e5170346a1_9 e
example : tests check_35e5170346a1_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第十条（节选）　市、县（市、区）人民政府对在农村人居环境治理工作中做出显著成绩的单位和个人，应当按照有关规定给予表彰和奖励。
依指定依据办理
-/
def check_b649b4c03e2e_10 : Rule := ⟨.basis, "市、县（市、区）人民政府对在农村人居环境治理工作中做出显著成绩的单位和个人，", "按照有关规定", "给予表彰和奖励"⟩
theorem rule_b649b4c03e2e_10 (e : Evidence) :
    review check_b649b4c03e2e_10 e = .complete ↔ fulfilled check_b649b4c03e2e_10 e :=
  complete_iff check_b649b4c03e2e_10 e
example : tests check_b649b4c03e2e_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第十二条（节选）　市、县（市、区）人民政府农业农村主管部门应当会同有关部门组织编制农村人居环境治理专项规划，
会同办理
-/
def check_b649b4c03e2e_12 : Rule := ⟨.joint, "市、县（市、区）人民政府农业农村主管部门", "会同有关部门", "组织编制农村人居环境治理专项规划"⟩
theorem rule_b649b4c03e2e_12 (e : Evidence) :
    review check_b649b4c03e2e_12 e = .complete ↔ fulfilled check_b649b4c03e2e_12 e :=
  complete_iff check_b649b4c03e2e_12 e
example : tests check_b649b4c03e2e_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第三十三条（节选）　县（市、区）、乡（镇）人民政府和街道办事处应当定期组织排查农村垃圾堆放点，
周期办理
-/
def check_b649b4c03e2e_33 : Rule := ⟨.period, "县（市、区）、乡（镇）人民政府和街道办事处", "定期", "组织排查农村垃圾堆放点"⟩
theorem rule_b649b4c03e2e_33 (e : Evidence) :
    review check_b649b4c03e2e_33 e = .complete ↔ fulfilled check_b649b4c03e2e_33 e :=
  complete_iff check_b649b4c03e2e_33 e
example : tests check_b649b4c03e2e_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白城市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04dcb07d55dc
原文节选
第十六条（节选）　接到投诉举报的部门，应当及时依法处理。
及时办理
-/
def check_771c1fab33d0_16 : Rule := ⟨.time, "接到投诉举报的部门，", "及时", "依法处理"⟩
theorem rule_771c1fab33d0_16 (e : Evidence) :
    review check_771c1fab33d0_16 e = .complete ↔ fulfilled check_771c1fab33d0_16 e :=
  complete_iff check_771c1fab33d0_16 e
example : tests check_771c1fab33d0_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白城市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a
原文节选
第六条（节选）　居民委员会、物业服务人，对不听从劝导、制止的违法养犬行为应当及时向有关行政管理部门报告。
及时办理
-/
def check_811d9e33df94_6 : Rule := ⟨.time, "居民委员会、物业服务人，对不听从劝导、制止的违法养犬行为", "及时", "向有关行政管理部门报告"⟩
theorem rule_811d9e33df94_6 (e : Evidence) :
    review check_811d9e33df94_6 e = .complete ↔ fulfilled check_811d9e33df94_6 e :=
  complete_iff check_811d9e33df94_6 e
example : tests check_811d9e33df94_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白城市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a
原文节选
第二十一条（节选）　对疑似患有狂犬病的犬只，养犬人应当立即向农业农村（畜牧）部门报告，
立即办理
-/
def check_811d9e33df94_21 : Rule := ⟨.time, "对疑似患有狂犬病的犬只，养犬人", "立即", "向农业农村（畜牧）部门报告"⟩
theorem rule_811d9e33df94_21 (e : Evidence) :
    review check_811d9e33df94_21 e = .complete ↔ fulfilled check_811d9e33df94_21 e :=
  complete_iff check_811d9e33df94_21 e
example : tests check_811d9e33df94_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白城市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a
原文节选
第二十六条（节选）　病死、病害犬只应当按照国家有关规定进行无害化处理。
依指定依据办理
-/
def check_811d9e33df94_26 : Rule := ⟨.basis, "病死、病害犬只", "按照国家有关规定", "进行无害化处理"⟩
theorem rule_811d9e33df94_26 (e : Evidence) :
    review check_811d9e33df94_26 e = .complete ↔ fulfilled check_811d9e33df94_26 e :=
  complete_iff check_811d9e33df94_26 e
example : tests check_811d9e33df94_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白城市城四家子城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e8967d207c9
原文节选
第十一条（节选）　对在城址保护工作中有突出贡献的单位和个人，市、区人民政府应当按照国家和省有关规定给予表彰和奖励。
依指定依据办理
-/
def check_ad708deb756c_11 : Rule := ⟨.basis, "对在城址保护工作中有突出贡献的单位和个人，市、区人民政府", "按照国家和省有关规定", "给予表彰和奖励"⟩
theorem rule_ad708deb756c_11 (e : Evidence) :
    review check_ad708deb756c_11 e = .complete ↔ fulfilled check_ad708deb756c_11 e :=
  complete_iff check_ad708deb756c_11 e
example : tests check_ad708deb756c_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白城市城四家子城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e8967d207c9
原文节选
第二十条（节选）　区人民政府文物主管部门应当会同有关部门制定应急预案，
会同办理
-/
def check_ad708deb756c_20 : Rule := ⟨.joint, "区人民政府文物主管部门", "会同有关部门", "制定应急预案"⟩
theorem rule_ad708deb756c_20 (e : Evidence) :
    review check_ad708deb756c_20 e = .complete ↔ fulfilled check_ad708deb756c_20 e :=
  complete_iff check_ad708deb756c_20 e
example : tests check_ad708deb756c_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文节选
第六条（节选）　城市中的单位和有劳动能力的公民，应当依照国家有关规定履行植树或者其他绿化义务。
依指定依据办理
-/
def check_4759872cec30_6 : Rule := ⟨.basis, "城市中的单位和有劳动能力的公民，", "依照国家有关规定", "履行植树或者其他绿化义务"⟩
theorem rule_4759872cec30_6 (e : Evidence) :
    review check_4759872cec30_6 e = .complete ↔ fulfilled check_4759872cec30_6 e :=
  complete_iff check_4759872cec30_6 e
example : tests check_4759872cec30_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4
原文节选
第九条（节选）　市、县（市、区）人民政府和有关部门对有突出贡献的组织和个人，应当按照有关规定给予表彰或者奖励。
依指定依据办理
-/
def check_9cdedb8abc3d_9 : Rule := ⟨.basis, "市、县（市、区）人民政府和有关部门对有突出贡献的组织和个人，", "按照有关规定", "给予表彰或者奖励"⟩
theorem rule_9cdedb8abc3d_9 (e : Evidence) :
    review check_9cdedb8abc3d_9 e = .complete ↔ fulfilled check_9cdedb8abc3d_9 e :=
  complete_iff check_9cdedb8abc3d_9 e
example : tests check_9cdedb8abc3d_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b
原文节选
第二十七条（节选）　工业企业及医疗、科研等单位产生的工业固体废物或者危险废物，应当按照有关法律、法规规定管理和处置，
依指定依据办理
-/
def check_0a0afbdea6a5_27 : Rule := ⟨.basis, "工业企业及医疗、科研等单位产生的工业固体废物或者危险废物，", "按照有关法律、法规规定", "管理和处置"⟩
theorem rule_0a0afbdea6a5_27 (e : Evidence) :
    review check_0a0afbdea6a5_27 e = .complete ↔ fulfilled check_0a0afbdea6a5_27 e :=
  complete_iff check_0a0afbdea6a5_27 e
example : tests check_0a0afbdea6a5_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文节选
第三十一条（节选）　城市排水设施堵塞、损坏的，产权人应当及时清掏、疏浚和修复，
及时办理
-/
def check_6e6f0c4a01d3_31 : Rule := ⟨.time, "城市排水设施堵塞、损坏的，产权人", "及时", "清掏、疏浚和修复"⟩
theorem rule_6e6f0c4a01d3_31 (e : Evidence) :
    review check_6e6f0c4a01d3_31 e = .complete ↔ fulfilled check_6e6f0c4a01d3_31 e :=
  complete_iff check_6e6f0c4a01d3_31 e
example : tests check_6e6f0c4a01d3_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第二十六条（节选）　市、县（市、区）人民政府、开发区（园区）管委会、市新区办应当依照相关规定对文明行为进行表彰奖励，
依指定依据办理
-/
def check_54c40e0d3ebe_26 : Rule := ⟨.basis, "市、县（市、区）人民政府、开发区（园区）管委会、市新区办", "依照相关规定", "对文明行为进行表彰奖励"⟩
theorem rule_54c40e0d3ebe_26 (e : Evidence) :
    review check_54c40e0d3ebe_26 e = .complete ↔ fulfilled check_54c40e0d3ebe_26 e :=
  complete_iff check_54c40e0d3ebe_26 e
example : tests check_54c40e0d3ebe_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白城市草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948
原文节选
第七条（节选）　市、县（市、区）人民政府或草原主管部门对在草原生态管理、保护、建设、合理利用和科学研究等工作中做出显著成绩的单位和个人，应当按照国家和省有关规定给予奖励。
依指定依据办理
-/
def check_d2b66277f2e8_7 : Rule := ⟨.basis, "市、县（市、区）人民政府或草原主管部门对在草原生态管理、保护、建设、合理利用和科学研究等工作中做出显著成绩的单位和个人，", "按照国家和省有关规定", "给予奖励"⟩
theorem rule_d2b66277f2e8_7 (e : Evidence) :
    review check_d2b66277f2e8_7 e = .complete ↔ fulfilled check_d2b66277f2e8_7 e :=
  complete_iff check_d2b66277f2e8_7 e
example : tests check_d2b66277f2e8_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白城市草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948
原文节选
第八条（节选）　市、县（市、区）人民政府草原主管部门应当会同有关部门编制草原保护、建设、利用规划，
会同办理
-/
def check_d2b66277f2e8_8 : Rule := ⟨.joint, "市、县（市、区）人民政府草原主管部门", "会同有关部门", "编制草原保护、建设、利用规划"⟩
theorem rule_d2b66277f2e8_8 (e : Evidence) :
    review check_d2b66277f2e8_8 e = .complete ↔ fulfilled check_d2b66277f2e8_8 e :=
  complete_iff check_d2b66277f2e8_8 e
example : tests check_d2b66277f2e8_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
