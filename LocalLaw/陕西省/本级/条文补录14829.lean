import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第三十六条（节选）　基本养老保险基金实行收缴和支付两条线管理制度。
制度运行与推行核对
-/
def check_2445d4f8a228_36 : Rule :=
  ⟨"基本养老保险基金", .stated, "", .operate, none, "收缴和支付两条线管理制度"⟩
theorem rule_2445d4f8a228_36 (e : Evidence) :
    review check_2445d4f8a228_36 e = .matched ↔ confirmed check_2445d4f8a228_36 e :=
  matched_iff check_2445d4f8a228_36 e
example : tests check_2445d4f8a228_36 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
原文节选
第十二条（节选）　主要农作物和主要林木实行品种审定制度。
制度运行与推行核对
-/
def check_ca61f025824a_12 : Rule :=
  ⟨"主要农作物和主要林木", .stated, "", .operate, none, "品种审定制度"⟩
theorem rule_ca61f025824a_12 (e : Evidence) :
    review check_ca61f025824a_12 e = .matched ↔ confirmed check_ca61f025824a_12 e :=
  matched_iff check_ca61f025824a_12 e
example : tests check_ca61f025824a_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文节选
第二十一条（节选）　水文监测资料实行统一汇交制度。
制度运行与推行核对
-/
def check_8b6c80f213af_21 : Rule :=
  ⟨"水文监测资料", .stated, "", .operate, none, "统一汇交制度"⟩
theorem rule_8b6c80f213af_21 (e : Evidence) :
    review check_8b6c80f213af_21 e = .matched ↔ confirmed check_8b6c80f213af_21 e :=
  matched_iff check_8b6c80f213af_21 e
example : tests check_8b6c80f213af_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文节选
第六条（节选）　县级以上生态环境主管部门对本行政区域内饮用水水源保护实施统一监督管理。
制度运行与推行核对
-/
def check_0d6822fc71dd_6 : Rule :=
  ⟨"县级以上生态环境主管部门对本行政区域内饮用水水源保护", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_0d6822fc71dd_6 (e : Evidence) :
    review check_0d6822fc71dd_6 e = .matched ↔ confirmed check_0d6822fc71dd_6 e :=
  matched_iff check_0d6822fc71dd_6 e
example : tests check_0d6822fc71dd_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
