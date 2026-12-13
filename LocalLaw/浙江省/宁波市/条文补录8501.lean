import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《宁波保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d2ba34da5
原文节选
第十九条（节选）　保税区管委会与浙江宁波出口加工区管委会合署办公，浙江宁波出口加工区的行政管理参照本条例执行。
参照执行与事项核对
-/
def check_c92b2b524862_19 : Rule :=
  ⟨none, "保税区管委会与浙江宁波出口加工区管委会合署办公，浙江宁波出口加工区的行政管理", .byReference, "本条例执行", false⟩
theorem rule_c92b2b524862_19 (e : Evidence) :
    review check_c92b2b524862_19 e = expected check_c92b2b524862_19 ↔ applies check_c92b2b524862_19 e :=
  conclusion_iff check_c92b2b524862_19 e
example : tests check_c92b2b524862_19 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《宁波国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
原文节选
第三条（节选）　高新区内的开发、建设、管理及相关活动，适用本条例。
直接适用与事项核对
-/
def check_97021d2cfcef_3 : Rule :=
  ⟨none, "高新区内的开发、建设、管理及相关活动", .direct, "本条例", false⟩
theorem rule_97021d2cfcef_3 (e : Evidence) :
    review check_97021d2cfcef_3 e = expected check_97021d2cfcef_3 ↔ applies check_97021d2cfcef_3 e :=
  conclusion_iff check_97021d2cfcef_3 e
example : tests check_97021d2cfcef_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文节选
第二条（节选）　本市行政区域内的企业与职工依法开展工资集体协商，签订和履行工资集体协议，适用本条例。
直接适用与事项核对
-/
def check_724d51797d69_2 : Rule :=
  ⟨some "本市行政区域内", "的企业与职工依法开展工资集体协商，签订和履行工资集体协议", .direct, "本条例", false⟩
theorem rule_724d51797d69_2 (e : Evidence) :
    review check_724d51797d69_2 e = expected check_724d51797d69_2 ↔ applies check_724d51797d69_2 e :=
  conclusion_iff check_724d51797d69_2 e
example : tests check_724d51797d69_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第九十七条（节选）　业主共同决定自行管理物业管理区域的，参照本条例执行。
参照执行与事项核对
-/
def check_b4d71d310d83_97 : Rule :=
  ⟨none, "业主共同决定自行管理物业管理区域的", .byReference, "本条例执行", false⟩
theorem rule_b4d71d310d83_97 (e : Evidence) :
    review check_b4d71d310d83_97 e = expected check_b4d71d310d83_97 ↔ applies check_b4d71d310d83_97 e :=
  conclusion_iff check_b4d71d310d83_97 e
example : tests check_b4d71d310d83_97 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《宁波市城市排水和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
原文节选
第二条（节选）　本条例适用于本市城市、镇建成区以及其他实行城市化管理区域内排水和再生水利用的规划、建设、管理、维护及其相关监督保障活动。
直接适用与事项核对
-/
def check_6ce645655e0c_2 : Rule :=
  ⟨none, "本市城市、镇建成区以及其他实行城市化管理区域内排水和再生水利用的规划、建设、管理、维护及其相关监督保障活动", .direct, "本条例", false⟩
theorem rule_6ce645655e0c_2 (e : Evidence) :
    review check_6ce645655e0c_2 e = expected check_6ce645655e0c_2 ↔ applies check_6ce645655e0c_2 e :=
  conclusion_iff check_6ce645655e0c_2 e
example : tests check_6ce645655e0c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第二条（节选）　本条例适用于本市行政区域内城市、镇的建成区，建成区以外的经济开发区、产业园区、旅游景区、风景名胜区，以及市、县（市）人民政府确定实行城市化管理的其他区域。
直接适用与事项核对
-/
def check_df9634484fae_2 : Rule :=
  ⟨some "本市行政区域内", "城市、镇的建成区，建成区以外的经济开发区、产业园区、旅游景区、风景名胜区，以及市、县（市）人民政府确定实行城市化管理的其他区域", .direct, "本条例", false⟩
theorem rule_df9634484fae_2 (e : Evidence) :
    review check_df9634484fae_2 e = expected check_df9634484fae_2 ↔ applies check_df9634484fae_2 e :=
  conclusion_iff check_df9634484fae_2 e
example : tests check_df9634484fae_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
原文节选
第二条（节选）　本条例适用于慈城古县城的规划、保护、管理和利用。
直接适用与事项核对
-/
def check_8d7238f19493_2 : Rule :=
  ⟨none, "慈城古县城的规划、保护、管理和利用", .direct, "本条例", false⟩
theorem rule_8d7238f19493_2 (e : Evidence) :
    review check_8d7238f19493_2 e = expected check_8d7238f19493_2 ↔ applies check_8d7238f19493_2 e :=
  conclusion_iff check_8d7238f19493_2 e
example : tests check_8d7238f19493_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《宁波市气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e50a771b1
原文节选
第二条（节选）　本条例适用于本市行政区域以及管辖海域内的气候资源开发利用和保护活动。
直接适用与事项核对
-/
def check_ef22c24a3374_2 : Rule :=
  ⟨none, "本市行政区域以及管辖海域内的气候资源开发利用和保护活动", .direct, "本条例", false⟩
theorem rule_ef22c24a3374_2 (e : Evidence) :
    review check_ef22c24a3374_2 e = expected check_ef22c24a3374_2 ↔ applies check_ef22c24a3374_2 e :=
  conclusion_iff check_ef22c24a3374_2 e
example : tests check_ef22c24a3374_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《宁波市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc96f456499a
原文节选
第三十三条（节选）　街道、社区的法治建设工作可以参照本条例执行。
可选参照与事项核对
-/
def check_baaeaea0ec70_33 : Rule :=
  ⟨none, "街道、社区的法治建设工作", .optional, "本条例执行", false⟩
theorem rule_baaeaea0ec70_33 (e : Evidence) :
    review check_baaeaea0ec70_33 e = expected check_baaeaea0ec70_33 ↔ applies check_baaeaea0ec70_33 e :=
  conclusion_iff check_baaeaea0ec70_33 e
example : tests check_baaeaea0ec70_33 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《宁波市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685acbc6f50f56
原文节选
第二条（节选）　本条例适用于本市行政区域内科普设施建设、科普活动开展、科普组织和科普人员权益保护等工作。
直接适用与事项核对
-/
def check_60c958db5407_2 : Rule :=
  ⟨some "本市行政区域内", "科普设施建设、科普活动开展、科普组织和科普人员权益保护等工作", .direct, "本条例", false⟩
theorem rule_60c958db5407_2 (e : Evidence) :
    review check_60c958db5407_2 e = expected check_60c958db5407_2 ↔ applies check_60c958db5407_2 e :=
  conclusion_iff check_60c958db5407_2 e
example : tests check_60c958db5407_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《宁波市菜市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c
原文节选
第三十七条（节选）　村级农产品集中交易点的管理活动，参照本条例有关规定执行。
参照执行与事项核对
-/
def check_e4bc445c2a98_37 : Rule :=
  ⟨none, "村级农产品集中交易点的管理活动", .byReference, "本条例有关规定执行", true⟩
theorem rule_e4bc445c2a98_37 (e : Evidence) :
    review check_e4bc445c2a98_37 e = expected check_e4bc445c2a98_37 ↔ applies check_e4bc445c2a98_37 e :=
  conclusion_iff check_e4bc445c2a98_37 e
example : tests check_e4bc445c2a98_37 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

end LocalLaw.Supplement
