import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《宁德市城市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a
原文节选
第四条（节选）　停车场的规划、建设、使用和管理应当遵循政府主导、统筹规划、配套建设、方便使用和依法管理的原则。
并列原则核对
-/
def check_9fa9361329b2_4 : Rule := ⟨.principles, "停车场的规划、建设、使用和管理", "遵循", "政府主导", ["统筹规划", "配套建设", "方便使用和依法管理"]⟩
theorem rule_9fa9361329b2_4 (e : Evidence) :
    review check_9fa9361329b2_4 e = .unmet ↔ gap check_9fa9361329b2_4 e :=
  gap_iff check_9fa9361329b2_4 e
example : tests check_9fa9361329b2_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第十一条（节选）　建（构）筑物、道路、广场以及其他场所、设施，应当符合城市容貌标准。
标准规范核对
-/
def check_1afae8ff2aa6_11 : Rule := ⟨.technical, "建（构）筑物、道路、广场以及其他场所、设施，", "符合", "城市容貌标准", []⟩
theorem rule_1afae8ff2aa6_11 (e : Evidence) :
    review check_1afae8ff2aa6_11 e = .unmet ↔ gap check_1afae8ff2aa6_11 e :=
  gap_iff check_1afae8ff2aa6_11 e
example : tests check_1afae8ff2aa6_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文节选
第四条（节选）　户外广告和招牌设置应当遵循统一规划、合理布局、安全美观、节能环保的原则，
并列原则核对
-/
def check_8469af3207e6_4 : Rule := ⟨.principles, "户外广告和招牌设置", "遵循", "统一规划", ["合理布局", "安全美观", "节能环保"]⟩
theorem rule_8469af3207e6_4 (e : Evidence) :
    review check_8469af3207e6_4 e = .unmet ↔ gap check_8469af3207e6_4 e :=
  gap_iff check_8469af3207e6_4 e
example : tests check_8469af3207e6_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宁德市木拱廊桥保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67e536546b84
原文节选
第四条（节选）　木拱廊桥的保护管理，应当遵循安全第一、属地管理、全面保护、科学利用的原则。
并列原则核对
-/
def check_1f7454a102f4_4 : Rule := ⟨.principles, "木拱廊桥的保护管理，", "遵循", "安全第一", ["属地管理", "全面保护", "科学利用"]⟩
theorem rule_1f7454a102f4_4 (e : Evidence) :
    review check_1f7454a102f4_4 e = .unmet ↔ gap check_1f7454a102f4_4 e :=
  gap_iff check_1f7454a102f4_4 e
example : tests check_1f7454a102f4_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宁德市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f35df80c141d
原文节选
第七条（节选）　电动自行车应当符合强制性国家标准，
标准规范核对
-/
def check_1663955cf742_7 : Rule := ⟨.technical, "电动自行车", "符合", "强制性国家标准", []⟩
theorem rule_1663955cf742_7 (e : Evidence) :
    review check_1663955cf742_7 e = .unmet ↔ gap check_1663955cf742_7 e :=
  gap_iff check_1663955cf742_7 e
example : tests check_1663955cf742_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁德市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128285d996b2c
原文节选
第十四条（节选）　在畲族文化生态保护实验区示范点内从事生产、建设和开发，应当符合专项保护规划，
规划方案核对
-/
def check_d8a11a7b0d59_14 : Rule := ⟨.planning, "在畲族文化生态保护实验区示范点内从事生产、建设和开发，", "符合", "专项保护规划", []⟩
theorem rule_d8a11a7b0d59_14 (e : Evidence) :
    review check_d8a11a7b0d59_14 e = .unmet ↔ gap check_d8a11a7b0d59_14 e :=
  gap_iff check_d8a11a7b0d59_14 e
example : tests check_d8a11a7b0d59_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁德市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bab34a30cc4
原文节选
第二十三条（节选）　饮用水水源的水质应当符合国家规定的标准。
标准规范核对
-/
def check_d7fa16089cf9_23 : Rule := ⟨.technical, "饮用水水源的水质", "符合", "国家规定的标准", []⟩
theorem rule_d7fa16089cf9_23 (e : Evidence) :
    review check_d7fa16089cf9_23 e = .unmet ↔ gap check_d7fa16089cf9_23 e :=
  gap_iff check_d7fa16089cf9_23 e
example : tests check_d7fa16089cf9_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
