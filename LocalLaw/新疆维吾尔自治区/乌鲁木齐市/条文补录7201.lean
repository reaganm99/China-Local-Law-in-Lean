import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《乌鲁木齐市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0cd8d35a63ab
原文节选
第十二条（节选）　报纸、广播、电视、网络等公共媒体实施媒体监督机制，
制度运行与推行核对
-/
def check_e38a1a1b5c30_12 : Rule :=
  ⟨"报纸、广播、电视、网络等公共媒体", .stated, "", .implement, none, "媒体监督机制"⟩
theorem rule_e38a1a1b5c30_12 (e : Evidence) :
    review check_e38a1a1b5c30_12 e = .matched ↔ confirmed check_e38a1a1b5c30_12 e :=
  matched_iff check_e38a1a1b5c30_12 e
example : tests check_e38a1a1b5c30_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文节选
第十三条（节选）　城市排水实行许可制度。
制度运行与推行核对
-/
def check_50a753d7c8bd_13 : Rule :=
  ⟨"城市排水", .stated, "", .operate, none, "许可制度"⟩
theorem rule_50a753d7c8bd_13 (e : Evidence) :
    review check_50a753d7c8bd_13 e = .matched ↔ confirmed check_50a753d7c8bd_13 e :=
  matched_iff check_50a753d7c8bd_13 e
example : tests check_50a753d7c8bd_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文节选
第二十六条（节选）　民用建筑节能技术和产品实行认定制度。
制度运行与推行核对
-/
def check_fcff33f0bec0_26 : Rule :=
  ⟨"民用建筑节能技术和产品", .stated, "", .operate, none, "认定制度"⟩
theorem rule_fcff33f0bec0_26 (e : Evidence) :
    review check_fcff33f0bec0_26 e = .matched ↔ confirmed check_fcff33f0bec0_26 e :=
  matched_iff check_fcff33f0bec0_26 e
example : tests check_fcff33f0bec0_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《乌鲁木齐市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5cdb1360d
原文节选
第七条（节选）　取用水资源依法实行取水许可和有偿使用制度。
制度运行与推行核对
-/
def check_d381e2ed950a_7 : Rule :=
  ⟨"取用水资源", .stated, "依法", .operate, none, "取水许可和有偿使用制度"⟩
theorem rule_d381e2ed950a_7 (e : Evidence) :
    review check_d381e2ed950a_7 e = .matched ↔ confirmed check_d381e2ed950a_7 e :=
  matched_iff check_d381e2ed950a_7 e
example : tests check_d381e2ed950a_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第九条（节选）　居民生活用水实行定额用水管理。
制度运行与推行核对
-/
def check_6ecc7719b904_9 : Rule :=
  ⟨"居民生活用水", .stated, "", .operate, none, "定额用水管理"⟩
theorem rule_6ecc7719b904_9 (e : Evidence) :
    review check_6ecc7719b904_9 e = .matched ↔ confirmed check_6ecc7719b904_9 e :=
  matched_iff check_6ecc7719b904_9 e
example : tests check_6ecc7719b904_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《乌鲁木齐市高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6739fb99606a
原文节选
第十七条（节选）　开发区的土地依法实行集中统一管理。
制度运行与推行核对
-/
def check_e0ec2a3c178f_17 : Rule :=
  ⟨"开发区的土地", .stated, "依法", .operate, none, "集中统一管理"⟩
theorem rule_e0ec2a3c178f_17 (e : Evidence) :
    review check_e0ec2a3c178f_17 e = .matched ↔ confirmed check_e0ec2a3c178f_17 e :=
  matched_iff check_e0ec2a3c178f_17 e
example : tests check_e0ec2a3c178f_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
