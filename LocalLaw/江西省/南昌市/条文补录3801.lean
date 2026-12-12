import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第四条（节选）　低碳发展应当坚持科学规划、政府引导、市场运作、公众参与的原则。
原则适用核对
-/
def check_ee196aaff2f9_4 : Rule := ⟨"低碳发展", none, .principle, "科学规划、政府引导、市场运作、公众参与的原则",
    "科学规划、政府引导、市场运作、公众参与的原则", [], none⟩
theorem rule_ee196aaff2f9_4 (e : Evidence) :
    review check_ee196aaff2f9_4 e = .unmet ↔ gap check_ee196aaff2f9_4 e :=
  gap_iff check_ee196aaff2f9_4 e
example : tests check_ee196aaff2f9_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第三条（节选）　养犬管理应当遵循政府部门监管、养犬人自律、基层组织参与和社会公众监督相结合的原则。
原则适用核对
-/
def check_9646b249413f_3 : Rule := ⟨"养犬管理", none, .principle, "政府部门监管、养犬人自律、基层组织参与和社会公众监督相结合的原则",
    "政府部门监管、养犬人自律、基层组织参与和社会公众监督相结合的原则", [], none⟩
theorem rule_9646b249413f_3 (e : Evidence) :
    review check_9646b249413f_3 e = .unmet ↔ gap check_9646b249413f_3 e :=
  gap_iff check_9646b249413f_3 e
example : tests check_9646b249413f_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第十条（节选）　电子文本应当符合有关技术规范的要求。
符合要求核对
-/
def check_452da1ed019b_10 : Rule := ⟨"电子文本", none, .matchRule, "有关技术规范的要求",
    "有关技术规范的要求", [], none⟩
theorem rule_452da1ed019b_10 (e : Evidence) :
    review check_452da1ed019b_10 e = .unmet ↔ gap check_452da1ed019b_10 e :=
  gap_iff check_452da1ed019b_10 e
example : tests check_452da1ed019b_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第二条（节选）　在本市行政区域内从事城市供水、使用城市供水以及从事相关活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_76fc65901529_2 : Rule := ⟨"在本市行政区域内从事城市供水、使用城市供水以及从事相关活动的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_76fc65901529_2 (e : Evidence) :
    review check_76fc65901529_2 e = .unmet ↔ gap check_76fc65901529_2 e :=
  gap_iff check_76fc65901529_2 e
example : tests check_76fc65901529_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第二条（节选）　在市人民政府划定的市区内，一切单位和个人必须遵守本条例。
遵守执行核对
-/
def check_839286ba6fc9_2 : Rule := ⟨"在市人民政府划定的市区内，一切单位和个人", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_839286ba6fc9_2 (e : Evidence) :
    review check_839286ba6fc9_2 e = .unmet ↔ gap check_839286ba6fc9_2 e :=
  gap_iff check_839286ba6fc9_2 e
example : tests check_839286ba6fc9_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第十八条（节选）　建筑物、构筑物和其他设施，使用或者管理者应当按照规划要求设置市容景观灯饰。
依规办理核对
-/
def check_839286ba6fc9_18 : Rule := ⟨"建筑物、构筑物和其他设施，使用或者管理者", none, .applyRule, "规划要求",
    "规划要求", [], some "设置市容景观灯饰"⟩
theorem rule_839286ba6fc9_18 (e : Evidence) :
    review check_839286ba6fc9_18 e = .unmet ↔ gap check_839286ba6fc9_18 e :=
  gap_iff check_839286ba6fc9_18 e
example : tests check_839286ba6fc9_18 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第三条（节选）　城市道路管理应当遵循统一规划、配套建设、协调发展和建设、养护、管理并重的原则。
原则适用核对
-/
def check_40c423ded152_3 : Rule := ⟨"城市道路管理", none, .principle, "统一规划、配套建设、协调发展和建设、养护、管理并重的原则",
    "统一规划、配套建设、协调发展和建设、养护、管理并重的原则", [], none⟩
theorem rule_40c423ded152_3 (e : Evidence) :
    review check_40c423ded152_3 e = .unmet ↔ gap check_40c423ded152_3 e :=
  gap_iff check_40c423ded152_3 e
example : tests check_40c423ded152_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第十二条（节选）　农村社区应当按照每百名老年人一百平方米以上的标准配建居家养老服务设施。
依规办理核对
-/
def check_4883b5fc2504_12 : Rule := ⟨"农村社区", none, .applyRule, "每百名老年人一百平方米以上的标准",
    "每百名老年人一百平方米以上的标准", [], some "配建居家养老服务设施"⟩
theorem rule_4883b5fc2504_12 (e : Evidence) :
    review check_4883b5fc2504_12 e = .unmet ↔ gap check_4883b5fc2504_12 e :=
  gap_iff check_4883b5fc2504_12 e
example : tests check_4883b5fc2504_12 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第三十二条（节选）　排入城市排水设施的污水，应当符合国家颁布的《污水排入城市下水道水质标准》和《污水综合排放标准》。
符合要求核对
-/
def check_626236e74fa5_32 : Rule := ⟨"排入城市排水设施的污水，", none, .matchRule, "国家颁布的《污水排入城市下水道水质标准》和《污水综合排放标准》",
    "国家颁布的《污水排入城市下水道水质标准》和《污水综合排放标准》", [], none⟩
theorem rule_626236e74fa5_32 (e : Evidence) :
    review check_626236e74fa5_32 e = .unmet ↔ gap check_626236e74fa5_32 e :=
  gap_iff check_626236e74fa5_32 e
example : tests check_626236e74fa5_32 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第三条（节选）　房屋使用安全管理应当坚持安全第一、预防为主、属地管理、综合治理的原则。
原则适用核对
-/
def check_b95c3b1f5bf4_3 : Rule := ⟨"房屋使用安全管理", none, .principle, "安全第一、预防为主、属地管理、综合治理的原则",
    "安全第一、预防为主、属地管理、综合治理的原则", [], none⟩
theorem rule_b95c3b1f5bf4_3 (e : Evidence) :
    review check_b95c3b1f5bf4_3 e = .unmet ↔ gap check_b95c3b1f5bf4_3 e :=
  gap_iff check_b95c3b1f5bf4_3 e
example : tests check_b95c3b1f5bf4_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南昌市散装水泥应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817e6a85886
原文节选
第二条（节选）　本市行政区域内从事水泥、水泥制品、预拌混凝土和预拌砂浆生产、经营、运输、使用、管理的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_1f655f44a267_2 : Rule := ⟨"本市行政区域内从事水泥、水泥制品、预拌混凝土和预拌砂浆生产、经营、运输、使用、管理的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_1f655f44a267_2 (e : Evidence) :
    review check_1f655f44a267_2 e = .unmet ↔ gap check_1f655f44a267_2 e :=
  gap_iff check_1f655f44a267_2 e
example : tests check_1f655f44a267_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《南昌市粉煤灰综合利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b2a2729ad
原文节选
第三条（节选）　在本市行政区域排放、贮存、运输粉煤灰以及从事粉煤灰综合利用、科学研究等活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_9c8449e245f8_3 : Rule := ⟨"在本市行政区域排放、贮存、运输粉煤灰以及从事粉煤灰综合利用、科学研究等活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_9c8449e245f8_3 (e : Evidence) :
    review check_9c8449e245f8_3 e = .unmet ↔ gap check_9c8449e245f8_3 e :=
  gap_iff check_9c8449e245f8_3 e
example : tests check_9c8449e245f8_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
