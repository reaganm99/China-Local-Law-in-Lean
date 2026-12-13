import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第十八条（节选）　供热经营实行许可制度。
制度运行与推行核对
-/
def check_196f303b1151_18 : Rule :=
  ⟨"供热经营", .stated, "", .operate, none, "许可制度"⟩
theorem rule_196f303b1151_18 (e : Evidence) :
    review check_196f303b1151_18 e = .matched ↔ confirmed check_196f303b1151_18 e :=
  matched_iff check_196f303b1151_18 e
example : tests check_196f303b1151_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《兰州市城市节约用水管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1135451b19a0
原文节选
第十一条（节选）　城市非居民用水实行超定额累进加价制度，
制度运行与推行核对
-/
def check_56c3efcd5cb8_11 : Rule :=
  ⟨"城市非居民用水", .stated, "", .operate, none, "超定额累进加价制度"⟩
theorem rule_56c3efcd5cb8_11 (e : Evidence) :
    review check_56c3efcd5cb8_11 e = .matched ↔ confirmed check_56c3efcd5cb8_11 e :=
  matched_iff check_56c3efcd5cb8_11 e
example : tests check_56c3efcd5cb8_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第十五条（节选）　本市实行大气污染防治区域控制制度。
制度运行与推行核对
-/
def check_50618bb65177_15 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "大气污染防治区域控制制度"⟩
theorem rule_50618bb65177_15 (e : Evidence) :
    review check_50618bb65177_15 e = .matched ↔ confirmed check_50618bb65177_15 e :=
  matched_iff check_50618bb65177_15 e
example : tests check_50618bb65177_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第十条（节选）　无公害蔬菜生产基地实行产地认定制度。
制度运行与推行核对
-/
def check_903d833d992e_10 : Rule :=
  ⟨"无公害蔬菜生产基地", .stated, "", .operate, none, "产地认定制度"⟩
theorem rule_903d833d992e_10 (e : Evidence) :
    review check_903d833d992e_10 e = .matched ↔ confirmed check_903d833d992e_10 e :=
  matched_iff check_903d833d992e_10 e
example : tests check_903d833d992e_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第二十三条（节选）　无公害蔬菜经营应当实行进销台账、索证索票制度，
制度运行与推行核对
-/
def check_903d833d992e_23 : Rule :=
  ⟨"无公害蔬菜经营", .duty, "", .operate, none, "进销台账、索证索票制度"⟩
theorem rule_903d833d992e_23 (e : Evidence) :
    review check_903d833d992e_23 e = .matched ↔ confirmed check_903d833d992e_23 e :=
  matched_iff check_903d833d992e_23 e
example : tests check_903d833d992e_23 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .missing, .matched, .matched] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第二十八条（节选）　卫生创建、健康单位建设实行定期考核和动态管理制度。
制度运行与推行核对
-/
def check_8633607682b5_28 : Rule :=
  ⟨"卫生创建、健康单位建设", .stated, "", .operate, none, "定期考核和动态管理制度"⟩
theorem rule_8633607682b5_28 (e : Evidence) :
    review check_8633607682b5_28 e = .matched ↔ confirmed check_8633607682b5_28 e :=
  matched_iff check_8633607682b5_28 e
example : tests check_8633607682b5_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
原文节选
第四条（节选）　市、县（区）建立党建引领基层治理领导协调机制，
制度建设动作核对
-/
def check_a6cc13ee45bf_4 : Rule :=
  ⟨"市、县（区）", .stated, "", .establish, none, "党建引领基层治理领导协调机制"⟩
theorem rule_a6cc13ee45bf_4 (e : Evidence) :
    review check_a6cc13ee45bf_4 e = .matched ↔ confirmed check_a6cc13ee45bf_4 e :=
  matched_iff check_a6cc13ee45bf_4 e
example : tests check_a6cc13ee45bf_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第二十四条（节选）　轨道交通实行保护区管理制度，
制度运行与推行核对
-/
def check_2472ad7ec116_24 : Rule :=
  ⟨"轨道交通", .stated, "", .operate, none, "保护区管理制度"⟩
theorem rule_2472ad7ec116_24 (e : Evidence) :
    review check_2472ad7ec116_24 e = .matched ↔ confirmed check_2472ad7ec116_24 e :=
  matched_iff check_2472ad7ec116_24 e
example : tests check_2472ad7ec116_24 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第三十九条（节选）　市人民政府会同三市（州）人民政府建立健全旅游协同发展机制，
制度建立和完善分项核对
-/
def check_e5b7f3e671d2_39 : Rule :=
  ⟨"市人民政府会同三市（州）人民政府", .stated, "", .establish, (some .strengthen), "旅游协同发展机制"⟩
theorem rule_e5b7f3e671d2_39 (e : Evidence) :
    review check_e5b7f3e671d2_39 e = .matched ↔ confirmed check_e5b7f3e671d2_39 e :=
  matched_iff check_e5b7f3e671d2_39 e
example : tests check_e5b7f3e671d2_39 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文节选
第三十三条（节选）　大景区管理机构与市政府有关部门和县（区）人民政府建立联动机制，
制度建设动作核对
-/
def check_02bf2fd9aeaf_33 : Rule :=
  ⟨"大景区管理机构与市政府有关部门和县（区）人民政府", .stated, "", .establish, none, "联动机制"⟩
theorem rule_02bf2fd9aeaf_33 (e : Evidence) :
    review check_02bf2fd9aeaf_33 e = .matched ↔ confirmed check_02bf2fd9aeaf_33 e :=
  matched_iff check_02bf2fd9aeaf_33 e
example : tests check_02bf2fd9aeaf_33 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
