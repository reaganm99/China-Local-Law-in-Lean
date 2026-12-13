import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第三十六条（节选）　城市供水价格逐步实行居民生活用水阶梯式水价和非居民用水超定额加价制度，
制度运行与推行核对
-/
def check_1483ca679844_36 : Rule :=
  ⟨"城市供水价格", .stated, "逐步", .operate, none, "居民生活用水阶梯式水价和非居民用水超定额加价制度"⟩
theorem rule_1483ca679844_36 (e : Evidence) :
    review check_1483ca679844_36 e = .matched ↔ confirmed check_1483ca679844_36 e :=
  matched_iff check_1483ca679844_36 e
example : tests check_1483ca679844_36 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《汕头市基础教育投入保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3fa7d2302
原文节选
第二十四条（节选）　基础教育学校实行收费许可制度、收费公示制度和收费票据管理制度。
制度运行与推行核对
-/
def check_807c81afc841_24 : Rule :=
  ⟨"基础教育学校", .stated, "", .operate, none, "收费许可制度、收费公示制度和收费票据管理制度"⟩
theorem rule_807c81afc841_24 (e : Evidence) :
    review check_807c81afc841_24 e = .matched ↔ confirmed check_807c81afc841_24 e :=
  matched_iff check_807c81afc841_24 e
example : tests check_807c81afc841_24 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《汕头市练江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441
原文节选
第四十六条（节选）　市人民代表大会常务委员会与揭阳市人民代表大会常务委员会建立监督协同机制，
制度建设动作核对
-/
def check_1a86ba00de2b_46 : Rule :=
  ⟨"市人民代表大会常务委员会与揭阳市人民代表大会常务委员会", .stated, "", .establish, none, "监督协同机制"⟩
theorem rule_1a86ba00de2b_46 (e : Evidence) :
    review check_1a86ba00de2b_46 e = .matched ↔ confirmed check_1a86ba00de2b_46 e :=
  matched_iff check_1a86ba00de2b_46 e
example : tests check_1a86ba00de2b_46 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文节选
第五条（节选）　本市建立志愿服务工作协调机制。
制度建设动作核对
-/
def check_5c67d4ab7ea2_5 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "志愿服务工作协调机制"⟩
theorem rule_5c67d4ab7ea2_5 (e : Evidence) :
    review check_5c67d4ab7ea2_5 e = .matched ↔ confirmed check_5c67d4ab7ea2_5 e :=
  matched_iff check_5c67d4ab7ea2_5 e
example : tests check_5c67d4ab7ea2_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
