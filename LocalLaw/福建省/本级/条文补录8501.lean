import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《福建省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878aa143642
原文节选
第二条（节选）　本条例适用于本省境内的企业、事业单位中从事专业技术工作的在职专业技术人员（含专业技术管理人员）。
直接适用与事项核对
-/
def check_60835743f05b_2 : Rule :=
  ⟨none, "本省境内的企业、事业单位中从事专业技术工作的在职专业技术人员（含专业技术管理人员）", .direct, "本条例", false⟩
theorem rule_60835743f05b_2 (e : Evidence) :
    review check_60835743f05b_2 e = expected check_60835743f05b_2 ↔ applies check_60835743f05b_2 e :=
  conclusion_iff check_60835743f05b_2 e
example : tests check_60835743f05b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《福建省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878aa143642
原文节选
第二十二条（节选）　中央属及外地驻闽企业、事业单位参照本条例执行。
参照执行与事项核对
-/
def check_60835743f05b_22 : Rule :=
  ⟨none, "中央属及外地驻闽企业、事业单位", .byReference, "本条例执行", false⟩
theorem rule_60835743f05b_22 (e : Evidence) :
    review check_60835743f05b_22 e = expected check_60835743f05b_22 ↔ applies check_60835743f05b_22 e :=
  conclusion_iff check_60835743f05b_22 e
example : tests check_60835743f05b_22 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《福建省事业单位人事争议处理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa457730aa4
原文节选
第二条（节选）　本规定适用于事业单位与其工作人员之间因辞职、辞退及履行聘用合同发生的人事争议的处理，以及法律、法规规定的其他人事争议的处理。
直接适用与事项核对
-/
def check_5182caef76ce_2 : Rule :=
  ⟨none, "事业单位与其工作人员之间因辞职、辞退及履行聘用合同发生的人事争议的处理，以及法律、法规规定的其他人事争议的处理", .direct, "本规定", false⟩
theorem rule_5182caef76ce_2 (e : Evidence) :
    review check_5182caef76ce_2 e = expected check_5182caef76ce_2 ↔ applies check_5182caef76ce_2 e :=
  conclusion_iff check_5182caef76ce_2 e
example : tests check_5182caef76ce_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《福建省事业单位人事争议处理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa457730aa4
原文节选
第三十条（节选）　民办非企业单位和与其建立聘用合同关系的工作人员因履行聘用合同发生的争议，参照本规定执行。
参照执行与事项核对
-/
def check_5182caef76ce_30 : Rule :=
  ⟨none, "民办非企业单位和与其建立聘用合同关系的工作人员因履行聘用合同发生的争议", .byReference, "本规定执行", false⟩
theorem rule_5182caef76ce_30 (e : Evidence) :
    review check_5182caef76ce_30 e = expected check_5182caef76ce_30 ↔ applies check_5182caef76ce_30 e :=
  conclusion_iff check_5182caef76ce_30 e
example : tests check_5182caef76ce_30 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《福建省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804628737a18ca
原文节选
第二条（节选）　省人大常委会对权限范围内的本省国家机关工作人员的任命、免职、撤职、决定代理职务以及通过人选、接受辞职，适用本条例。
直接适用与事项核对
-/
def check_810702b3ed5d_2 : Rule :=
  ⟨none, "省人大常委会对权限范围内的本省国家机关工作人员的任命、免职、撤职、决定代理职务以及通过人选、接受辞职", .direct, "本条例", false⟩
theorem rule_810702b3ed5d_2 (e : Evidence) :
    review check_810702b3ed5d_2 e = expected check_810702b3ed5d_2 ↔ applies check_810702b3ed5d_2 e :=
  conclusion_iff check_810702b3ed5d_2 e
example : tests check_810702b3ed5d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《福建省人民代表大会常务委员会关于加强对法律法规执行情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f97d7e3a39
原文节选
第十九条（节选）　市、县（市、区）人大常委会的执法检查监督可以参照本规定执行。
可选参照与事项核对
-/
def check_7567bd1001b7_19 : Rule :=
  ⟨none, "市、县（市、区）人大常委会的执法检查监督", .optional, "本规定执行", false⟩
theorem rule_7567bd1001b7_19 (e : Evidence) :
    review check_7567bd1001b7_19 e = expected check_7567bd1001b7_19 ↔ applies check_7567bd1001b7_19 e :=
  conclusion_iff check_7567bd1001b7_19 e
example : tests check_7567bd1001b7_19 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第五十四条（节选）　驻闽研究开发机构、高等院校承担本省财政性资金资助项目开展科技成果转化活动的，参照本条例有关规定执行。
参照执行与事项核对
-/
def check_36b1793e431f_54 : Rule :=
  ⟨none, "驻闽研究开发机构、高等院校承担本省财政性资金资助项目开展科技成果转化活动的", .byReference, "本条例有关规定执行", true⟩
theorem rule_36b1793e431f_54 (e : Evidence) :
    review check_36b1793e431f_54 e = expected check_36b1793e431f_54 ↔ applies check_36b1793e431f_54 e :=
  conclusion_iff check_36b1793e431f_54 e
example : tests check_36b1793e431f_54 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《福建省保护华侨房屋租赁权益的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285452fc13d4
原文节选
第十二条（节选）　本规定适用于港澳同胞在本省行政区域内的私有房屋。
直接适用与事项核对
-/
def check_6e78ac9ad7a7_12 : Rule :=
  ⟨none, "港澳同胞在本省行政区域内的私有房屋", .direct, "本规定", false⟩
theorem rule_6e78ac9ad7a7_12 (e : Evidence) :
    review check_6e78ac9ad7a7_12 e = expected check_6e78ac9ad7a7_12 ↔ applies check_6e78ac9ad7a7_12 e :=
  conclusion_iff check_6e78ac9ad7a7_12 e
example : tests check_6e78ac9ad7a7_12 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文节选
第三十二条（节选）　林业公路的路政管理可参照本条例执行。
可选参照与事项核对
-/
def check_aafcd7199ffd_32 : Rule :=
  ⟨none, "林业公路的路政管理", .optional, "本条例执行", false⟩
theorem rule_aafcd7199ffd_32 (e : Evidence) :
    review check_aafcd7199ffd_32 e = expected check_aafcd7199ffd_32 ↔ applies check_aafcd7199ffd_32 e :=
  conclusion_iff check_aafcd7199ffd_32 e
example : tests check_aafcd7199ffd_32 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《福建省华侨历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db43932325326
原文节选
第三十九条（节选）　归侨和外籍华人历史文化遗存的保护管理，参照本条例执行。
参照执行与事项核对
-/
def check_b7c73e090ffa_39 : Rule :=
  ⟨none, "归侨和外籍华人历史文化遗存的保护管理", .byReference, "本条例执行", false⟩
theorem rule_b7c73e090ffa_39 (e : Evidence) :
    review check_b7c73e090ffa_39 e = expected check_b7c73e090ffa_39 ↔ applies check_b7c73e090ffa_39 e :=
  conclusion_iff check_b7c73e090ffa_39 e
example : tests check_b7c73e090ffa_39 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《福建省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287420b2320b
原文节选
第三十三条（节选）　香港特别行政区、澳门特别行政区居民在我省捐赠兴办公益事业，可以参照本条例执行。
可选参照与事项核对
-/
def check_6549541c9c36_33 : Rule :=
  ⟨none, "香港特别行政区、澳门特别行政区居民在我省捐赠兴办公益事业", .optional, "本条例执行", false⟩
theorem rule_6549541c9c36_33 (e : Evidence) :
    review check_6549541c9c36_33 e = expected check_6549541c9c36_33 ↔ applies check_6549541c9c36_33 e :=
  conclusion_iff check_6549541c9c36_33 e
example : tests check_6549541c9c36_33 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《福建省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df70e8c2e4e24
原文节选
第二条（节选）　人大常委会讨论、决定本行政区域内经济、政治、文化、社会、生态文明建设等方面具有全局性、根本性、长远性，关系改革发展稳定大局和人民群众切身利益的重大事项，适用本规定。
直接适用与事项核对
-/
def check_08c489470381_2 : Rule :=
  ⟨none, "人大常委会讨论、决定本行政区域内经济、政治、文化、社会、生态文明建设等方面具有全局性、根本性、长远性，关系改革发展稳定大局和人民群众切身利益的重大事项", .direct, "本规定", false⟩
theorem rule_08c489470381_2 (e : Evidence) :
    review check_08c489470381_2 e = expected check_08c489470381_2 ↔ applies check_08c489470381_2 e :=
  conclusion_iff check_08c489470381_2 e
example : tests check_08c489470381_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
原文节选
第三十四条（节选）　本省范围内建制镇的容貌和环境卫生管理可参照本办法执行。
可选参照与事项核对
-/
def check_a67a2579b4a4_34 : Rule :=
  ⟨none, "本省范围内建制镇的容貌和环境卫生管理", .optional, "本办法执行", false⟩
theorem rule_a67a2579b4a4_34 (e : Evidence) :
    review check_a67a2579b4a4_34 e = expected check_a67a2579b4a4_34 ↔ applies check_a67a2579b4a4_34 e :=
  conclusion_iff check_a67a2579b4a4_34 e
example : tests check_a67a2579b4a4_34 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文节选
第三十七条（节选）　在城市规划区外国有土地上的房屋产权登记，参照本条例执行。
参照执行与事项核对
-/
def check_ce545c71258e_37 : Rule :=
  ⟨none, "在城市规划区外国有土地上的房屋产权登记", .byReference, "本条例执行", false⟩
theorem rule_ce545c71258e_37 (e : Evidence) :
    review check_ce545c71258e_37 e = expected check_ce545c71258e_37 ↔ applies check_ce545c71258e_37 e :=
  conclusion_iff check_ce545c71258e_37 e
example : tests check_ce545c71258e_37 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《福建省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128631cca2229
原文节选
第二十条（节选）　香港特别行政区、澳门特别行政区和台湾地区的企业、其他经济组织或者个人以及华侨在本省的投资企业，适用本条例。
直接适用与事项核对
-/
def check_397580c0f0a6_20 : Rule :=
  ⟨none, "香港特别行政区、澳门特别行政区和台湾地区的企业、其他经济组织或者个人以及华侨在本省的投资企业", .direct, "本条例", false⟩
theorem rule_397580c0f0a6_20 (e : Evidence) :
    review check_397580c0f0a6_20 e = expected check_397580c0f0a6_20 ↔ applies check_397580c0f0a6_20 e :=
  conclusion_iff check_397580c0f0a6_20 e
example : tests check_397580c0f0a6_20 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文节选
第三十八条（节选）　国家机关和与之建立劳动关系的职工参照本条例执行。
参照执行与事项核对
-/
def check_0bf2f3cfdc27_38 : Rule :=
  ⟨none, "国家机关和与之建立劳动关系的职工", .byReference, "本条例执行", false⟩
theorem rule_0bf2f3cfdc27_38 (e : Evidence) :
    review check_0bf2f3cfdc27_38 e = expected check_0bf2f3cfdc27_38 ↔ applies check_0bf2f3cfdc27_38 e :=
  conclusion_iff check_0bf2f3cfdc27_38 e
example : tests check_0bf2f3cfdc27_38 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第三十七条（节选）　本省公民在本省行政区域外见义勇为的，参照本条例办理。
参照执行与事项核对
-/
def check_0f8ef197873c_37 : Rule :=
  ⟨none, "本省公民在本省行政区域外见义勇为的", .byReference, "本条例办理", false⟩
theorem rule_0f8ef197873c_37 (e : Evidence) :
    review check_0f8ef197873c_37 e = expected check_0f8ef197873c_37 ↔ applies check_0f8ef197873c_37 e :=
  conclusion_iff check_0f8ef197873c_37 e
example : tests check_0f8ef197873c_37 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第七十条（节选）　国家机关、承担行政职能以及从事公益服务的事业单位、人民团体、社会团体的安全生产工作参照本条例执行。
参照执行与事项核对
-/
def check_9fd29a9da5cc_70 : Rule :=
  ⟨none, "国家机关、承担行政职能以及从事公益服务的事业单位、人民团体、社会团体的安全生产工作", .byReference, "本条例执行", false⟩
theorem rule_9fd29a9da5cc_70 (e : Evidence) :
    review check_9fd29a9da5cc_70 e = expected check_9fd29a9da5cc_70 ↔ applies check_9fd29a9da5cc_70 e :=
  conclusion_iff check_9fd29a9da5cc_70 e
example : tests check_9fd29a9da5cc_70 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《福建省实施《中华人民共和国农村土地承包法》若干问题的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7710537f5
原文节选
第十二条（节选）　村民委员会改为社区居民委员会的，未被依法征收的原村集体所有的农村土地承包，参照本规定执行。
参照执行与事项核对
-/
def check_7391ba17d580_12 : Rule :=
  ⟨none, "村民委员会改为社区居民委员会的，未被依法征收的原村集体所有的农村土地承包", .byReference, "本规定执行", false⟩
theorem rule_7391ba17d580_12 (e : Evidence) :
    review check_7391ba17d580_12 e = expected check_7391ba17d580_12 ↔ applies check_7391ba17d580_12 e :=
  conclusion_iff check_7391ba17d580_12 e
example : tests check_7391ba17d580_12 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第六十四条（节选）　具体工作程序参照本办法执行。
参照执行与事项核对
-/
def check_0b08bedcdc43_64 : Rule :=
  ⟨none, "具体工作程序", .byReference, "本办法执行", false⟩
theorem rule_0b08bedcdc43_64 (e : Evidence) :
    review check_0b08bedcdc43_64 e = expected check_0b08bedcdc43_64 ↔ applies check_0b08bedcdc43_64 e :=
  conclusion_iff check_0b08bedcdc43_64 e
example : tests check_0b08bedcdc43_64 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文节选
第三十四条（节选）　不设区的市、市辖区、街道以及开发区、林区、垦区等设立村民委员会的，适用本办法有关规定。
直接适用与事项核对
-/
def check_e013f4ca8f2e_34 : Rule :=
  ⟨none, "不设区的市、市辖区、街道以及开发区、林区、垦区等设立村民委员会的", .direct, "本办法有关规定", true⟩
theorem rule_e013f4ca8f2e_34 (e : Evidence) :
    review check_e013f4ca8f2e_34 e = expected check_e013f4ca8f2e_34 ↔ applies check_e013f4ca8f2e_34 e :=
  conclusion_iff check_e013f4ca8f2e_34 e
example : tests check_e013f4ca8f2e_34 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文节选
第四十一条（节选）　乡、民族乡、镇及开发区、独立工矿区、林区、垦区等设立居民委员会的，适用本办法有关规定。
直接适用与事项核对
-/
def check_0e1c11fbaba7_41 : Rule :=
  ⟨none, "乡、民族乡、镇及开发区、独立工矿区、林区、垦区等设立居民委员会的", .direct, "本办法有关规定", true⟩
theorem rule_0e1c11fbaba7_41 (e : Evidence) :
    review check_0e1c11fbaba7_41 e = expected check_0e1c11fbaba7_41 ↔ applies check_0e1c11fbaba7_41 e :=
  conclusion_iff check_0e1c11fbaba7_41 e
example : tests check_0e1c11fbaba7_41 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第六十条（节选）　抢险救灾及其他临时性房屋建筑和农民自建的低层住宅建筑，不适用本条例。
排除适用与事项核对
-/
def check_e9cdd2da3691_60 : Rule :=
  ⟨none, "抢险救灾及其他临时性房屋建筑和农民自建的低层住宅建筑", .exclude, "本条例", false⟩
theorem rule_e9cdd2da3691_60 (e : Evidence) :
    review check_e9cdd2da3691_60 e = expected check_e9cdd2da3691_60 ↔ applies check_e9cdd2da3691_60 e :=
  conclusion_iff check_e9cdd2da3691_60 e
example : tests check_e9cdd2da3691_60 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文节选
第三十六条（节选）　不设区的市、市辖区、街道及开发区、林区、垦区等设立村民委员会的，适用本办法有关规定。
直接适用与事项核对
-/
def check_ef70b5ebcc81_36 : Rule :=
  ⟨none, "不设区的市、市辖区、街道及开发区、林区、垦区等设立村民委员会的", .direct, "本办法有关规定", true⟩
theorem rule_ef70b5ebcc81_36 (e : Evidence) :
    review check_ef70b5ebcc81_36 e = expected check_ef70b5ebcc81_36 ↔ applies check_ef70b5ebcc81_36 e :=
  conclusion_iff check_ef70b5ebcc81_36 e
example : tests check_ef70b5ebcc81_36 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第三十五条（节选）　国有农、林、渔场场部建设管理，适用本条例。
直接适用与事项核对
-/
def check_75a7ddc08d4e_35 : Rule :=
  ⟨none, "国有农、林、渔场场部建设管理", .direct, "本条例", false⟩
theorem rule_75a7ddc08d4e_35 (e : Evidence) :
    review check_75a7ddc08d4e_35 e = expected check_75a7ddc08d4e_35 ↔ applies check_75a7ddc08d4e_35 e :=
  conclusion_iff check_75a7ddc08d4e_35 e
example : tests check_75a7ddc08d4e_35 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第二条（节选）　独立核算的村民小组、乡（镇）所在地的居民委员会的财务管理活动参照本条例规定执行。
参照执行与事项核对
-/
def check_a4e5b9f52cc8_2 : Rule :=
  ⟨none, "独立核算的村民小组、乡（镇）所在地的居民委员会的财务管理活动", .byReference, "本条例规定执行", false⟩
theorem rule_a4e5b9f52cc8_2 (e : Evidence) :
    review check_a4e5b9f52cc8_2 e = expected check_a4e5b9f52cc8_2 ↔ applies check_a4e5b9f52cc8_2 e :=
  conclusion_iff check_a4e5b9f52cc8_2 e
example : tests check_a4e5b9f52cc8_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《福建省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc8473c0507d
原文节选
第二条（节选）　在本省行政区域以及毗邻海域内从事气候资源保护和利用活动的，适用本条例。
直接适用与事项核对
-/
def check_2f2ccac6d2cf_2 : Rule :=
  ⟨none, "在本省行政区域以及毗邻海域内从事气候资源保护和利用活动的", .direct, "本条例", false⟩
theorem rule_2f2ccac6d2cf_2 (e : Evidence) :
    review check_2f2ccac6d2cf_2 e = expected check_2f2ccac6d2cf_2 ↔ applies check_2f2ccac6d2cf_2 e :=
  conclusion_iff check_2f2ccac6d2cf_2 e
example : tests check_2f2ccac6d2cf_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第四十八条（节选）　本省内河水域的搜寻救助工作，参照本条例执行。
参照执行与事项核对
-/
def check_f310a655a25c_48 : Rule :=
  ⟨none, "本省内河水域的搜寻救助工作", .byReference, "本条例执行", false⟩
theorem rule_f310a655a25c_48 (e : Evidence) :
    review check_f310a655a25c_48 e = expected check_f310a655a25c_48 ↔ applies check_f310a655a25c_48 e :=
  conclusion_iff check_f310a655a25c_48 e
example : tests check_f310a655a25c_48 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《福建省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6753008d634f
原文节选
第二条（节选）　本省海洋经济及其管理与服务相关活动，适用本条例。
直接适用与事项核对
-/
def check_94ce44fbded7_2 : Rule :=
  ⟨none, "本省海洋经济及其管理与服务相关活动", .direct, "本条例", false⟩
theorem rule_94ce44fbded7_2 (e : Evidence) :
    review check_94ce44fbded7_2 e = expected check_94ce44fbded7_2 ↔ applies check_94ce44fbded7_2 e :=
  conclusion_iff check_94ce44fbded7_2 e
example : tests check_94ce44fbded7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文节选
第四十六条（节选）　渔业港口的管理不适用本条例。
排除适用与事项核对
-/
def check_5ab1fd097ab2_46 : Rule :=
  ⟨none, "渔业港口的管理", .exclude, "本条例", false⟩
theorem rule_5ab1fd097ab2_46 (e : Evidence) :
    review check_5ab1fd097ab2_46 e = expected check_5ab1fd097ab2_46 ↔ applies check_5ab1fd097ab2_46 e :=
  conclusion_iff check_5ab1fd097ab2_46 e
example : tests check_5ab1fd097ab2_46 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第二条（节选）　非住宅物业管理及其监督管理活动，参照本条例有关规定执行。
参照执行与事项核对
-/
def check_52156570acf2_2 : Rule :=
  ⟨none, "非住宅物业管理及其监督管理活动", .byReference, "本条例有关规定执行", true⟩
theorem rule_52156570acf2_2 (e : Evidence) :
    review check_52156570acf2_2 e = expected check_52156570acf2_2 ↔ applies check_52156570acf2_2 e :=
  conclusion_iff check_52156570acf2_2 e
example : tests check_52156570acf2_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第四十八条（节选）　设区的市、县级生态公益林参照本条例执行。
参照执行与事项核对
-/
def check_f4396bc09c9d_48 : Rule :=
  ⟨none, "设区的市、县级生态公益林", .byReference, "本条例执行", false⟩
theorem rule_f4396bc09c9d_48 (e : Evidence) :
    review check_f4396bc09c9d_48 e = expected check_f4396bc09c9d_48 ↔ applies check_f4396bc09c9d_48 e :=
  conclusion_iff check_f4396bc09c9d_48 e
example : tests check_f4396bc09c9d_48 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文节选
第二条（节选）　本省行政区域及其毗邻海域内电信设施的建设与保护适用本条例。
直接适用与事项核对
-/
def check_fdf5f53d1ffe_2 : Rule :=
  ⟨none, "本省行政区域及其毗邻海域内电信设施的建设与保护", .direct, "本条例", false⟩
theorem rule_fdf5f53d1ffe_2 (e : Evidence) :
    review check_fdf5f53d1ffe_2 e = expected check_fdf5f53d1ffe_2 ↔ applies check_fdf5f53d1ffe_2 e :=
  conclusion_iff check_fdf5f53d1ffe_2 e
example : tests check_fdf5f53d1ffe_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文节选
第四十条（节选）　国家安全机关及其他通信网络运行单位电信专用设施的保护，适用本条例。
直接适用与事项核对
-/
def check_fdf5f53d1ffe_40 : Rule :=
  ⟨none, "国家安全机关及其他通信网络运行单位电信专用设施的保护", .direct, "本条例", false⟩
theorem rule_fdf5f53d1ffe_40 (e : Evidence) :
    review check_fdf5f53d1ffe_40 e = expected check_fdf5f53d1ffe_40 ↔ applies check_fdf5f53d1ffe_40 e :=
  conclusion_iff check_fdf5f53d1ffe_40 e
example : tests check_fdf5f53d1ffe_40 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文节选
第六十九条（节选）　油料和食用植物油的安全保障工作参照本条例执行。
参照执行与事项核对
-/
def check_3eec6a90b5bc_69 : Rule :=
  ⟨none, "油料和食用植物油的安全保障工作", .byReference, "本条例执行", false⟩
theorem rule_3eec6a90b5bc_69 (e : Evidence) :
    review check_3eec6a90b5bc_69 e = expected check_3eec6a90b5bc_69 ↔ applies check_3eec6a90b5bc_69 e :=
  conclusion_iff check_3eec6a90b5bc_69 e
example : tests check_3eec6a90b5bc_69 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《福建省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2158b4230ab1
原文节选
第三十三条（节选）　具有行政管理职能的各类开发区、产业园区管委会的统计工作参照本条例执行。
参照执行与事项核对
-/
def check_94ec5413429e_33 : Rule :=
  ⟨none, "具有行政管理职能的各类开发区、产业园区管委会的统计工作", .byReference, "本条例执行", false⟩
theorem rule_94ec5413429e_33 (e : Evidence) :
    review check_94ec5413429e_33 e = expected check_94ec5413429e_33 ↔ applies check_94ec5413429e_33 e :=
  conclusion_iff check_94ec5413429e_33 e
example : tests check_94ec5413429e_33 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文节选
第二条（节选）　从事本省管辖的沿海港湾和内河航道、航道设施以及与通航有关的设施的规划、建设、养护和管理等活动，适用本条例。
直接适用与事项核对
-/
def check_8279be21f511_2 : Rule :=
  ⟨none, "从事本省管辖的沿海港湾和内河航道、航道设施以及与通航有关的设施的规划、建设、养护和管理等活动", .direct, "本条例", false⟩
theorem rule_8279be21f511_2 (e : Evidence) :
    review check_8279be21f511_2 e = expected check_8279be21f511_2 ↔ applies check_8279be21f511_2 e :=
  conclusion_iff check_8279be21f511_2 e
example : tests check_8279be21f511_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文节选
第四十六条（节选）　渔业专用航道由渔业主管部门参照本条例规定进行管理。
参照执行与事项核对
-/
def check_8279be21f511_46 : Rule :=
  ⟨none, "渔业专用航道由渔业主管部门", .byReference, "本条例规定进行管理", false⟩
theorem rule_8279be21f511_46 (e : Evidence) :
    review check_8279be21f511_46 e = expected check_8279be21f511_46 ↔ applies check_8279be21f511_46 e :=
  conclusion_iff check_8279be21f511_46 e
example : tests check_8279be21f511_46 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第二条（节选）　在本省辖区内的防洪工作及与防洪有关的活动，适用本条例。
直接适用与事项核对
-/
def check_f0948cd3f72e_2 : Rule :=
  ⟨some "在本省辖区内", "的防洪工作及与防洪有关的活动", .direct, "本条例", false⟩
theorem rule_f0948cd3f72e_2 (e : Evidence) :
    review check_f0948cd3f72e_2 e = expected check_f0948cd3f72e_2 ↔ applies check_f0948cd3f72e_2 e :=
  conclusion_iff check_f0948cd3f72e_2 e
example : tests check_f0948cd3f72e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第五十四条（节选）　乡、民族乡、镇的人民代表大会开展预算审查监督，参照本条例执行。
参照执行与事项核对
-/
def check_d4eef2272051_54 : Rule :=
  ⟨none, "乡、民族乡、镇的人民代表大会开展预算审查监督", .byReference, "本条例执行", false⟩
theorem rule_d4eef2272051_54 (e : Evidence) :
    review check_d4eef2272051_54 e = expected check_d4eef2272051_54 ↔ applies check_d4eef2272051_54 e :=
  conclusion_iff check_d4eef2272051_54 e
example : tests check_d4eef2272051_54 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
