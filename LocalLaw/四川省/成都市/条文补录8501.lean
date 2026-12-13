import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《成都市《中华人民共和国河道管理条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dda95f8511e2f
原文节选
第二条（节选）　本实施办法适用于成都市行政区域内河道（包括人工水道、行洪区、蓄洪区和滞洪区等）的规划、整治、利用、保护及其相关管理活动。
直接适用与事项核对
-/
def check_69225fb6b000_2 : Rule :=
  ⟨none, "成都市行政区域内河道（包括人工水道、行洪区、蓄洪区和滞洪区等）的规划、整治、利用、保护及其相关管理活动", .direct, "本实施办法", false⟩
theorem rule_69225fb6b000_2 (e : Evidence) :
    review check_69225fb6b000_2 e = expected check_69225fb6b000_2 ↔ applies check_69225fb6b000_2 e :=
  conclusion_iff check_69225fb6b000_2 e
example : tests check_69225fb6b000_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文节选
第三十六条（节选）　各区（市）县人大常委会任免国家机关工作人员可参照本条例执行。
可选参照与事项核对
-/
def check_fd803b1c39d5_36 : Rule :=
  ⟨none, "各区（市）县人大常委会任免国家机关工作人员", .optional, "本条例执行", false⟩
theorem rule_fd803b1c39d5_36 (e : Evidence) :
    review check_fd803b1c39d5_36 e = expected check_fd803b1c39d5_36 ↔ applies check_fd803b1c39d5_36 e :=
  conclusion_iff check_fd803b1c39d5_36 e
example : tests check_fd803b1c39d5_36 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文节选
第二条（节选）　直管公有住房、单位自管住房、公共租赁住房、保障性租赁住房的租赁活动以及民宿等按日或者按小时计费的住宿经营活动不适用本条例。
排除适用与事项核对
-/
def check_5fd4f1b8ea7f_2 : Rule :=
  ⟨none, "直管公有住房、单位自管住房、公共租赁住房、保障性租赁住房的租赁活动以及民宿等按日或者按小时计费的住宿经营活动", .exclude, "本条例", false⟩
theorem rule_5fd4f1b8ea7f_2 (e : Evidence) :
    review check_5fd4f1b8ea7f_2 e = expected check_5fd4f1b8ea7f_2 ↔ applies check_5fd4f1b8ea7f_2 e :=
  conclusion_iff check_5fd4f1b8ea7f_2 e
example : tests check_5fd4f1b8ea7f_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《成都市兴隆湖区域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1393140b91bbd
原文节选
第二条（节选）　兴隆湖区域的规划、建设、保护、管理及其监督等活动，适用本条例。
直接适用与事项核对
-/
def check_4c9598dcd48e_2 : Rule :=
  ⟨none, "兴隆湖区域的规划、建设、保护、管理及其监督等活动", .direct, "本条例", false⟩
theorem rule_4c9598dcd48e_2 (e : Evidence) :
    review check_4c9598dcd48e_2 e = expected check_4c9598dcd48e_2 ↔ applies check_4c9598dcd48e_2 e :=
  conclusion_iff check_4c9598dcd48e_2 e
example : tests check_4c9598dcd48e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文节选
第五十九条（节选）　市人民政府与相关城市人民政府协商开通毗邻城市间公共汽车客运的，可以参照本条例执行。
可选参照与事项核对
-/
def check_dcffcea8d02f_59 : Rule :=
  ⟨none, "市人民政府与相关城市人民政府协商开通毗邻城市间公共汽车客运的", .optional, "本条例执行", false⟩
theorem rule_dcffcea8d02f_59 (e : Evidence) :
    review check_dcffcea8d02f_59 e = expected check_dcffcea8d02f_59 ↔ applies check_dcffcea8d02f_59 e :=
  conclusion_iff check_dcffcea8d02f_59 e
example : tests check_dcffcea8d02f_59 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《成都市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a267315332e5d
原文节选
第二条（节选）　本条例适用于本市城市规划区以及农村新型社区等实行城市化管理区域城市照明的规划设计、建设施工、运行维护及其监督管理活动。
直接适用与事项核对
-/
def check_3c7f56a488ab_2 : Rule :=
  ⟨none, "本市城市规划区以及农村新型社区等实行城市化管理区域城市照明的规划设计、建设施工、运行维护及其监督管理活动", .direct, "本条例", false⟩
theorem rule_3c7f56a488ab_2 (e : Evidence) :
    review check_3c7f56a488ab_2 e = expected check_3c7f56a488ab_2 ↔ applies check_3c7f56a488ab_2 e :=
  conclusion_iff check_3c7f56a488ab_2 e
example : tests check_3c7f56a488ab_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第二条（节选）　因抢险、抢修、救灾等应急需要而进行的施工活动不适用本条例。
排除适用与事项核对
-/
def check_d299359a93b4_2 : Rule :=
  ⟨none, "因抢险、抢修、救灾等应急需要而进行的施工活动", .exclude, "本条例", false⟩
theorem rule_d299359a93b4_2 (e : Evidence) :
    review check_d299359a93b4_2 e = expected check_d299359a93b4_2 ↔ applies check_d299359a93b4_2 e :=
  conclusion_iff check_d299359a93b4_2 e
example : tests check_d299359a93b4_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文节选
第三条（节选）　利用城市轨道交通地下公共空间和在地面轨道两侧建筑控制区范围内向不特定公众发布广告的，适用本条例。
直接适用与事项核对
-/
def check_1d3a7abe210d_3 : Rule :=
  ⟨none, "利用城市轨道交通地下公共空间和在地面轨道两侧建筑控制区范围内向不特定公众发布广告的", .direct, "本条例", false⟩
theorem rule_1d3a7abe210d_3 (e : Evidence) :
    review check_1d3a7abe210d_3 e = expected check_1d3a7abe210d_3 ↔ applies check_1d3a7abe210d_3 e :=
  conclusion_iff check_1d3a7abe210d_3 e
example : tests check_1d3a7abe210d_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第六十条（节选）　幼儿园、托儿所未成年人的安全保护适用本条例。
直接适用与事项核对
-/
def check_999769ae7558_60 : Rule :=
  ⟨none, "幼儿园、托儿所未成年人的安全保护", .direct, "本条例", false⟩
theorem rule_999769ae7558_60 (e : Evidence) :
    review check_999769ae7558_60 e = expected check_999769ae7558_60 ↔ applies check_999769ae7558_60 e :=
  conclusion_iff check_999769ae7558_60 e
example : tests check_999769ae7558_60 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文节选
第二条（节选）　城市公共汽车和电车、道路旅客运输车辆、道路货物运输车辆等车辆的停车场规划、建设、使用和管理等活动不适用本条例。
排除适用与事项核对
-/
def check_7ec8d810156a_2 : Rule :=
  ⟨none, "城市公共汽车和电车、道路旅客运输车辆、道路货物运输车辆等车辆的停车场规划、建设、使用和管理等活动", .exclude, "本条例", false⟩
theorem rule_7ec8d810156a_2 (e : Evidence) :
    review check_7ec8d810156a_2 e = expected check_7ec8d810156a_2 ↔ applies check_7ec8d810156a_2 e :=
  conclusion_iff check_7ec8d810156a_2 e
example : tests check_7ec8d810156a_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文节选
第三条（节选）　本市行政区域内燃气规划与建设、燃气经营与服务、燃气设施保护、燃气使用、燃气安全管理与应急保障等相关活动，适用本条例。
直接适用与事项核对
-/
def check_4188d2d5268c_3 : Rule :=
  ⟨some "本市行政区域内", "燃气规划与建设、燃气经营与服务、燃气设施保护、燃气使用、燃气安全管理与应急保障等相关活动", .direct, "本条例", false⟩
theorem rule_4188d2d5268c_3 (e : Evidence) :
    review check_4188d2d5268c_3 e = expected check_4188d2d5268c_3 ↔ applies check_4188d2d5268c_3 e :=
  conclusion_iff check_4188d2d5268c_3 e
example : tests check_4188d2d5268c_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第六十条（节选）　实行自行管理的物业管理区域，物业服务人与管理人的承接查验参照本条例执行。
参照执行与事项核对
-/
def check_82d30cd49249_60 : Rule :=
  ⟨none, "实行自行管理的物业管理区域，物业服务人与管理人的承接查验", .byReference, "本条例执行", false⟩
theorem rule_82d30cd49249_60 (e : Evidence) :
    review check_82d30cd49249_60 e = expected check_82d30cd49249_60 ↔ applies check_82d30cd49249_60 e :=
  conclusion_iff check_82d30cd49249_60 e
example : tests check_82d30cd49249_60 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第二条（节选）　本条例适用于环城生态区的规划、建设、管理及其监督活动。
直接适用与事项核对
-/
def check_ab30fc61aa5b_2 : Rule :=
  ⟨none, "环城生态区的规划、建设、管理及其监督活动", .direct, "本条例", false⟩
theorem rule_ab30fc61aa5b_2 (e : Evidence) :
    review check_ab30fc61aa5b_2 e = expected check_ab30fc61aa5b_2 ↔ applies check_ab30fc61aa5b_2 e :=
  conclusion_iff check_ab30fc61aa5b_2 e
example : tests check_ab30fc61aa5b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第二条（节选）　本条例适用于在本市行政区域内从事科学研究、技术开发、科学技术成果转化、科学技术普及、科学技术交流合作以及相关管理服务等活动。
直接适用与事项核对
-/
def check_dc9e860d555c_2 : Rule :=
  ⟨some "在本市行政区域内", "从事科学研究、技术开发、科学技术成果转化、科学技术普及、科学技术交流合作以及相关管理服务等活动", .direct, "本条例", false⟩
theorem rule_dc9e860d555c_2 (e : Evidence) :
    review check_dc9e860d555c_2 e = expected check_dc9e860d555c_2 ↔ applies check_dc9e860d555c_2 e :=
  conclusion_iff check_dc9e860d555c_2 e
example : tests check_dc9e860d555c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《成都市龙泉山城市森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86
原文节选
第二条（节选）　本条例适用于城市森林公园的规划、建设、管理及其监督等活动。
直接适用与事项核对
-/
def check_e581c3678186_2 : Rule :=
  ⟨none, "城市森林公园的规划、建设、管理及其监督等活动", .direct, "本条例", false⟩
theorem rule_e581c3678186_2 (e : Evidence) :
    review check_e581c3678186_2 e = expected check_e581c3678186_2 ↔ applies check_e581c3678186_2 e :=
  conclusion_iff check_e581c3678186_2 e
example : tests check_e581c3678186_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
