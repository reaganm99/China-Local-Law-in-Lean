import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《平遥推光漆器髹饰技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a839d226f7a7a
原文节选
第十五条（节选）　鼓励和支持编撰出版平遥推光漆器髹饰技艺题材专著、译著、图册。
鼓励与支持事项
-/
def check_bee3c3390662_15 : Rule := ⟨.both, "", none, "编撰出版平遥推光漆器髹饰技艺题材专著、译著、图册"⟩
theorem rule_bee3c3390662_15 (e : Evidence) (c : Claim) :
    review check_bee3c3390662_15 e c = .matchesText ↔ applies check_bee3c3390662_15 e c :=
  matches_iff check_bee3c3390662_15 e c
example : tests check_bee3c3390662_15 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《平遥推光漆器髹饰技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a839d226f7a7a
原文节选
第十七条（节选）　鼓励和支持平遥推光漆器髹饰技艺从业人员参加国家级展赛。
鼓励与支持事项
-/
def check_bee3c3390662_17 : Rule := ⟨.both, "", none, "平遥推光漆器髹饰技艺从业人员参加国家级展赛"⟩
theorem rule_bee3c3390662_17 (e : Evidence) (c : Claim) :
    review check_bee3c3390662_17 e c = .matchesText ↔ applies check_bee3c3390662_17 e c :=
  matches_iff check_bee3c3390662_17 e c
example : tests check_bee3c3390662_17 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋中市平遥牛肉保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb688cad20b70
原文节选
第十一条（节选）　鼓励和支持符合条件的平遥牛肉生产者申请使用地理标志专用标志、平遥牛肉证明商标。
鼓励与支持事项
-/
def check_57375bba726f_11 : Rule := ⟨.both, "", some "符合条件的", "平遥牛肉生产者申请使用地理标志专用标志、平遥牛肉证明商标"⟩
theorem rule_57375bba726f_11 (e : Evidence) (c : Claim) :
    review check_57375bba726f_11 e c = .matchesText ↔ applies check_57375bba726f_11 e c :=
  matches_iff check_57375bba726f_11 e c
example : tests check_57375bba726f_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋中市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
原文节选
第十六条（节选）　鼓励乡镇、农村推广应用清洁能源生活炉灶。
鼓励事项
-/
def check_dd849316cd96_16 : Rule := ⟨.encourage, "", none, "乡镇、农村推广应用清洁能源生活炉灶"⟩
theorem rule_dd849316cd96_16 (e : Evidence) (c : Claim) :
    review check_dd849316cd96_16 e c = .matchesText ↔ applies check_dd849316cd96_16 e c :=
  matches_iff check_dd849316cd96_16 e c
example : tests check_dd849316cd96_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋中市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
原文节选
第二十二条（节选）　鼓励燃煤使用单位按照环保要求实施超低排放改造。
鼓励事项
-/
def check_dd849316cd96_22 : Rule := ⟨.encourage, "", none, "燃煤使用单位按照环保要求实施超低排放改造"⟩
theorem rule_dd849316cd96_22 (e : Evidence) (c : Claim) :
    review check_dd849316cd96_22 e c = .matchesText ↔ applies check_dd849316cd96_22 e c :=
  matches_iff check_dd849316cd96_22 e c
example : tests check_dd849316cd96_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋中市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa
原文节选
第二十条（节选）　鼓励社会力量通过投资、捐赠等方式参与、运营生活垃圾分类管理工作。
鼓励事项
-/
def check_9dc24a9dc065_20 : Rule := ⟨.encourage, "", none, "社会力量通过投资、捐赠等方式参与、运营生活垃圾分类管理工作"⟩
theorem rule_9dc24a9dc065_20 (e : Evidence) (c : Claim) :
    review check_9dc24a9dc065_20 e c = .matchesText ↔ applies check_9dc24a9dc065_20 e c :=
  matches_iff check_9dc24a9dc065_20 e c
example : tests check_9dc24a9dc065_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋中市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882caea9ef0dd1
原文节选
第七条（节选）　鼓励电动自行车所有人投保驾驶人员人身意外伤害险、第三者责任险等相关保险。
鼓励事项
-/
def check_3bd5ade0056f_7 : Rule := ⟨.encourage, "", none, "电动自行车所有人投保驾驶人员人身意外伤害险、第三者责任险等相关保险"⟩
theorem rule_3bd5ade0056f_7 (e : Evidence) (c : Claim) :
    review check_3bd5ade0056f_7 e c = .matchesText ↔ applies check_3bd5ade0056f_7 e c :=
  matches_iff check_3bd5ade0056f_7 e c
example : tests check_3bd5ade0056f_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文节选
第六条（节选）　鼓励电梯生产、经营、使用、维护保养等单位投保电梯安全责任保险。
鼓励事项
-/
def check_8d97717d95e4_6 : Rule := ⟨.encourage, "", none, "电梯生产、经营、使用、维护保养等单位投保电梯安全责任保险"⟩
theorem rule_8d97717d95e4_6 (e : Evidence) (c : Claim) :
    review check_8d97717d95e4_6 e c = .matchesText ↔ applies check_8d97717d95e4_6 e c :=
  matches_iff check_8d97717d95e4_6 e c
example : tests check_8d97717d95e4_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋中市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169db78f8966f0a
原文节选
第九条（节选）　鼓励单位和个人在农业生产、造林绿化、交通运输等活动中使用餐厨废弃物资源化产品。
鼓励事项
-/
def check_ec05bfbecb8b_9 : Rule := ⟨.encourage, "", none, "单位和个人在农业生产、造林绿化、交通运输等活动中使用餐厨废弃物资源化产品"⟩
theorem rule_ec05bfbecb8b_9 (e : Evidence) (c : Claim) :
    review check_ec05bfbecb8b_9 e c = .matchesText ↔ applies check_ec05bfbecb8b_9 e c :=
  matches_iff check_ec05bfbecb8b_9 e c
example : tests check_ec05bfbecb8b_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
