import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《岳麓山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06017026a37e5
原文节选
第十七条（节选）　任何单位和个人不得擅自从事摆摊设点、照相摄影、游艺娱乐等经营活动。
普遍禁止
-/
def check_b07c18552faf_17 : Rule := ⟨.publicActors, "任何单位和个人", "擅自从事摆摊设点、照相摄影、游艺娱乐等经营活动", true⟩
theorem rule_b07c18552faf_17 (xs : List Entry) :
    review check_b07c18552faf_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b07c18552faf_17 x :=
  witness _ _
example : tests check_b07c18552faf_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浏阳河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4509ac96d3d
原文节选
第十三条（节选）　任何单位和个人不得侵占和破坏浏阳河的河道、航道设施。
普遍禁止
-/
def check_9723e4b8a9b8_13 : Rule := ⟨.publicActors, "任何单位和个人", "侵占和破坏浏阳河的河道、航道设施", true⟩
theorem rule_9723e4b8a9b8_13 (xs : List Entry) :
    review check_9723e4b8a9b8_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9723e4b8a9b8_13 x :=
  witness _ _
example : tests check_9723e4b8a9b8_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第二十六条（节选）　任何单位和个人不得擅自增加出租汽车数量。
普遍禁止
-/
def check_186f49e2f736_26 : Rule := ⟨.publicActors, "任何单位和个人", "擅自增加出租汽车数量", true⟩
theorem rule_186f49e2f736_26 (xs : List Entry) :
    review check_186f49e2f736_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_186f49e2f736_26 x :=
  witness _ _
example : tests check_186f49e2f736_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第四十一条（节选）　任何单位和个人不得围堵妨碍公共客运车辆正常运营。
普遍禁止
-/
def check_186f49e2f736_41 : Rule := ⟨.publicActors, "任何单位和个人", "围堵妨碍公共客运车辆正常运营", true⟩
theorem rule_186f49e2f736_41 (xs : List Entry) :
    review check_186f49e2f736_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_186f49e2f736_41 x :=
  witness _ _
example : tests check_186f49e2f736_41 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第八条（节选）　任何单位和个人不得损毁、侵占、盗窃地下管线。
普遍禁止
-/
def check_526bc4b7236d_8 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、侵占、盗窃地下管线", true⟩
theorem rule_526bc4b7236d_8 (xs : List Entry) :
    review check_526bc4b7236d_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_526bc4b7236d_8 x :=
  witness _ _
example : tests check_526bc4b7236d_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第五条（节选）　居（村）民委员会应当协助做好城市管理工作，动员辖区单位和居（村）民参与相关城市管理活动。
村居委员会职责
-/
def check_936d43f730bf_5 : Rule := ⟨.committees, "居（村）民委员会", "协助做好城市管理工作，动员辖区单位和居（村）民参与相关城市管理活动", false⟩
theorem rule_936d43f730bf_5 (xs : List Entry) :
    review check_936d43f730bf_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_936d43f730bf_5 x :=
  witness _ _
example : tests check_936d43f730bf_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第四十一条（节选）　任何单位和个人不得擅自移动、涂改或者损毁标牌、标志、安全设施和警示牌。
普遍禁止
-/
def check_23dc8af0ed94_41 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、涂改或者损毁标牌、标志、安全设施和警示牌", true⟩
theorem rule_23dc8af0ed94_41 (xs : List Entry) :
    review check_23dc8af0ed94_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_23dc8af0ed94_41 x :=
  witness _ _
example : tests check_23dc8af0ed94_41 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第五条（节选）　社区居民委员会、村民委员会应当协助做好居家养老服务工作。
村居委员会职责
-/
def check_74641ee329ee_5 : Rule := ⟨.committees, "社区居民委员会、村民委员会", "协助做好居家养老服务工作", false⟩
theorem rule_74641ee329ee_5 (xs : List Entry) :
    review check_74641ee329ee_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_74641ee329ee_5 x :=
  witness _ _
example : tests check_74641ee329ee_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长沙市征地补偿安置若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f8c58031650
原文节选
第二条（节选）　乡（镇）人民政府、街道办事处应当配合做好土地征收补偿安置工作。
乡镇和街道职责
-/
def check_c5d8a3f74220_2 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "配合做好土地征收补偿安置工作", false⟩
theorem rule_c5d8a3f74220_2 (xs : List Entry) :
    review check_c5d8a3f74220_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c5d8a3f74220_2 x :=
  witness _ _
example : tests check_c5d8a3f74220_2 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长沙市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d19224d90
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当支持和配合本辖区内开展的慈善活动。
乡镇和街道职责
-/
def check_34afc8529bbb_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "支持和配合本辖区内开展的慈善活动", false⟩
theorem rule_34afc8529bbb_4 (xs : List Entry) :
    review check_34afc8529bbb_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_34afc8529bbb_4 x :=
  witness _ _
example : tests check_34afc8529bbb_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第五条（节选）　居（村）民委员会应当加强文明行为宣传和引导，协助开展文明行为促进工作。
村居委员会职责
-/
def check_e183ce488332_5 : Rule := ⟨.committees, "居（村）民委员会", "加强文明行为宣传和引导，协助开展文明行为促进工作", false⟩
theorem rule_e183ce488332_5 (xs : List Entry) :
    review check_e183ce488332_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e183ce488332_5 x :=
  witness _ _
example : tests check_e183ce488332_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长沙市株树桥水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282673c368fe
原文节选
第八条（节选）　任何单位和个人不得破坏和擅自移动。
普遍禁止
-/
def check_d35091af297d_8 : Rule := ⟨.publicActors, "任何单位和个人", "破坏和擅自移动", true⟩
theorem rule_d35091af297d_8 (xs : List Entry) :
    review check_d35091af297d_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d35091af297d_8 x :=
  witness _ _
example : tests check_d35091af297d_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长沙市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ea78776d44
原文节选
第四条（节选）　乡镇人民政府和街道办事处应当指定人员负责本机关的档案工作，并对所属单位、村（居）民委员会的档案工作实行监督和指导。
乡镇和街道职责
-/
def check_d59dc1d78fec_4 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "指定人员负责本机关的档案工作，并对所属单位、村（居）民委员会的档案工作实行监督和指导", false⟩
theorem rule_d59dc1d78fec_4 (xs : List Entry) :
    review check_d59dc1d78fec_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d59dc1d78fec_4 x :=
  witness _ _
example : tests check_d59dc1d78fec_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第五条（节选）　村民委员会、居民委员会应当协助当地人民政府做好殡葬管理工作。
村居委员会职责
-/
def check_7017398b2769_5 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助当地人民政府做好殡葬管理工作", false⟩
theorem rule_7017398b2769_5 (xs : List Entry) :
    review check_7017398b2769_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7017398b2769_5 x :=
  witness _ _
example : tests check_7017398b2769_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第十一条（节选）　任何单位和个人不得损毁或者擅自移动饮用水水源保护区的地理界标、警示标志和宣传标志、责任公示牌以及护栏围网。
普遍禁止
-/
def check_4f541893adba_11 : Rule := ⟨.publicActors, "任何单位和个人", "损毁或者擅自移动饮用水水源保护区的地理界标、警示标志和宣传标志、责任公示牌以及护栏围网", true⟩
theorem rule_4f541893adba_11 (xs : List Entry) :
    review check_4f541893adba_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f541893adba_11 x :=
  witness _ _
example : tests check_4f541893adba_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第二十八条（节选）　任何单位、个人不得向雨水收集口、雨水管道排放或者倾倒废水、污水、污物和垃圾等废弃物。
普遍禁止
-/
def check_4f541893adba_28 : Rule := ⟨.publicActors, "任何单位、个人", "向雨水收集口、雨水管道排放或者倾倒废水、污水、污物和垃圾等废弃物", true⟩
theorem rule_4f541893adba_28 (xs : List Entry) :
    review check_4f541893adba_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f541893adba_28 x :=
  witness _ _
example : tests check_4f541893adba_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长沙市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c03d52c305ad
原文节选
第十六条（节选）　乡（镇）人民政府、街道办事处应当完善湿地保护工作机制，加强湿地日常巡查，建立湿地管护网络。
乡镇和街道职责
-/
def check_b8f0e46ee953_16 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "完善湿地保护工作机制，加强湿地日常巡查，建立湿地管护网络", false⟩
theorem rule_b8f0e46ee953_16 (xs : List Entry) :
    review check_b8f0e46ee953_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b8f0e46ee953_16 x :=
  witness _ _
example : tests check_b8f0e46ee953_16 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长沙市烟花爆竹安全生产与产业引导条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86dcfe4208db
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当按照职责对辖区内生产企业安全生产状况进行监督检查，协助上级人民政府有关部门依法履行烟花爆竹安全生产监督管理职责。
乡镇和街道职责
-/
def check_414fb8b19e32_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责对辖区内生产企业安全生产状况进行监督检查，协助上级人民政府有关部门依法履行烟花爆竹安全生产监督管理职责", false⟩
theorem rule_414fb8b19e32_3 (xs : List Entry) :
    review check_414fb8b19e32_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_414fb8b19e32_3 x :=
  witness _ _
example : tests check_414fb8b19e32_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文节选
第四条（节选）　乡镇人民政府和街道办事处应当落实属地网格化管理责任，提升安全监管能力。
乡镇和街道职责
-/
def check_a17f0c8551a5_4 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "落实属地网格化管理责任，提升安全监管能力", false⟩
theorem rule_a17f0c8551a5_4 (xs : List Entry) :
    review check_a17f0c8551a5_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a17f0c8551a5_4 x :=
  witness _ _
example : tests check_a17f0c8551a5_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长沙市爱国卫生工作若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfce57d943e56
原文节选
第五条（节选）　村（居）民委员会应当协助乡镇人民政府、街道办事处开展爱国卫生工作。
村居委员会职责
-/
def check_372cb2d91895_5 : Rule := ⟨.committees, "村（居）民委员会", "协助乡镇人民政府、街道办事处开展爱国卫生工作", false⟩
theorem rule_372cb2d91895_5 (xs : List Entry) :
    review check_372cb2d91895_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_372cb2d91895_5 x :=
  witness _ _
example : tests check_372cb2d91895_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长沙市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817db085877
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当做好蔬菜基地管理的有关具体工作。
乡镇和街道职责
-/
def check_3da03c6a3dc5_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好蔬菜基地管理的有关具体工作", false⟩
theorem rule_3da03c6a3dc5_4 (xs : List Entry) :
    review check_3da03c6a3dc5_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3da03c6a3dc5_4 x :=
  witness _ _
example : tests check_3da03c6a3dc5_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长沙市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817db085877
原文节选
第十五条（节选）　任何单位和个人不得截留或者挪用蔬菜基地扶持资金。
普遍禁止
-/
def check_3da03c6a3dc5_15 : Rule := ⟨.publicActors, "任何单位和个人", "截留或者挪用蔬菜基地扶持资金", true⟩
theorem rule_3da03c6a3dc5_15 (xs : List Entry) :
    review check_3da03c6a3dc5_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3da03c6a3dc5_15 x :=
  witness _ _
example : tests check_3da03c6a3dc5_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第三十条（节选）　任何单位和个人不得毁损或者擅自移动轨道交通沿线工程监测设施。
普遍禁止
-/
def check_22e2bec29548_30 : Rule := ⟨.publicActors, "任何单位和个人", "毁损或者擅自移动轨道交通沿线工程监测设施", true⟩
theorem rule_22e2bec29548_30 (xs : List Entry) :
    review check_22e2bec29548_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_22e2bec29548_30 x :=
  witness _ _
example : tests check_22e2bec29548_30 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第六十条（节选）　任何单位和个人不得毁损或者擅自移动安全保护区边界标志。
普遍禁止
-/
def check_22e2bec29548_60 : Rule := ⟨.publicActors, "任何单位和个人", "毁损或者擅自移动安全保护区边界标志", true⟩
theorem rule_22e2bec29548_60 (xs : List Entry) :
    review check_22e2bec29548_60 xs = .conflict ↔ ∃ x ∈ xs, contrary check_22e2bec29548_60 x :=
  witness _ _
example : tests check_22e2bec29548_60 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
