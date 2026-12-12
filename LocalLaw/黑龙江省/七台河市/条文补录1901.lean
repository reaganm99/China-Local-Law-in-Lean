import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《七台河市冰雪产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9c2554d5ac4
原文节选
第九条（节选）　鼓励和支持市场主体拓展创新空间，充分发挥市场主体在推动冰雪科技成果转化中的作用。
政策表述与事项
-/
def check_eddd041e01e6_9 : Rule := ⟨"", [.encourage, .support], .none, "市场主体拓展创新空间，充分发挥市场主体在推动冰雪科技成果转化中的作用"⟩
theorem rule_eddd041e01e6_9 (e : Evidence) (cs : List Claim) :
    review check_eddd041e01e6_9 e cs = .matchesText ↔ applies check_eddd041e01e6_9 e cs :=
  matches_iff check_eddd041e01e6_9 e cs
example : tests check_eddd041e01e6_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《七台河市冰雪产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9c2554d5ac4
原文节选
第十条（节选）　鼓励在冰雪产业中应用大数据、云计算、人工智能等高新技术，提升冰雪产业的智能化、信息化水平。
政策表述与事项
-/
def check_eddd041e01e6_10 : Rule := ⟨"", [.encourage], .none, "在冰雪产业中应用大数据、云计算、人工智能等高新技术，提升冰雪产业的智能化、信息化水平"⟩
theorem rule_eddd041e01e6_10 (e : Evidence) (cs : List Claim) :
    review check_eddd041e01e6_10 e cs = .matchesText ↔ applies check_eddd041e01e6_10 e cs :=
  matches_iff check_eddd041e01e6_10 e cs
example : tests check_eddd041e01e6_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《七台河市冰雪产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9c2554d5ac4
原文节选
第十六条（节选）　鼓励依托本地冰雪资源与人文底蕴开发多元化冰雪旅游产品，打造具有地域特色的冰雪旅游精品线路和冰雪旅游品牌，推进冰雪旅游与乡村旅游、康养旅游、红色旅游等全季全域旅游融合发展。
政策表述与事项
-/
def check_eddd041e01e6_16 : Rule := ⟨"", [.encourage], .none, "依托本地冰雪资源与人文底蕴开发多元化冰雪旅游产品，打造具有地域特色的冰雪旅游精品线路和冰雪旅游品牌，推进冰雪旅游与乡村旅游、康养旅游、红色旅游等全季全域旅游融合发展"⟩
theorem rule_eddd041e01e6_16 (e : Evidence) (cs : List Claim) :
    review check_eddd041e01e6_16 e cs = .matchesText ↔ applies check_eddd041e01e6_16 e cs :=
  matches_iff check_eddd041e01e6_16 e cs
example : tests check_eddd041e01e6_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《七台河市冰雪产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9c2554d5ac4
原文节选
第十七条（节选）　鼓励和支持将本市抗联文化、矿工文化、冠军文化等优秀文化与冰雪元素结合，开发创作具有地方特色的冰雪演艺、剧目、影音作品及创意产品，发展冰雪文娱新业态。
政策表述与事项
-/
def check_eddd041e01e6_17 : Rule := ⟨"", [.encourage, .support], .none, "将本市抗联文化、矿工文化、冠军文化等优秀文化与冰雪元素结合，开发创作具有地方特色的冰雪演艺、剧目、影音作品及创意产品，发展冰雪文娱新业态"⟩
theorem rule_eddd041e01e6_17 (e : Evidence) (cs : List Claim) :
    review check_eddd041e01e6_17 e cs = .matchesText ↔ applies check_eddd041e01e6_17 e cs :=
  matches_iff check_eddd041e01e6_17 e cs
example : tests check_eddd041e01e6_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《七台河市冰雪产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9c2554d5ac4
原文节选
第十八条（节选）　鼓励和支持冰雪产业与旅游度假、历史文化、研学等融合，开展冰雕、雪雕、冰灯、冬捕、冰雪摄影、冰雪绘画等全民娱乐休闲类活动。
政策表述与事项
-/
def check_eddd041e01e6_18 : Rule := ⟨"", [.encourage, .support], .none, "冰雪产业与旅游度假、历史文化、研学等融合，开展冰雕、雪雕、冰灯、冬捕、冰雪摄影、冰雪绘画等全民娱乐休闲类活动"⟩
theorem rule_eddd041e01e6_18 (e : Evidence) (cs : List Claim) :
    review check_eddd041e01e6_18 e cs = .matchesText ↔ applies check_eddd041e01e6_18 e cs :=
  matches_iff check_eddd041e01e6_18 e cs
example : tests check_eddd041e01e6_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《七台河市冰雪产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9c2554d5ac4
原文节选
第二十条（节选）　支持建设冰雪装备产业园，提升产业整体竞争力。
政策表述与事项
-/
def check_eddd041e01e6_20 : Rule := ⟨"", [.support], .none, "建设冰雪装备产业园，提升产业整体竞争力"⟩
theorem rule_eddd041e01e6_20 (e : Evidence) (cs : List Claim) :
    review check_eddd041e01e6_20 e cs = .matchesText ↔ applies check_eddd041e01e6_20 e cs :=
  matches_iff check_eddd041e01e6_20 e cs
example : tests check_eddd041e01e6_20 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《七台河市冰雪产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9c2554d5ac4
原文节选
第二十一条（节选）　鼓励和支持冰雪装备制造企业开展技术创新和产品研发，提高冰雪装备的国产化水平和市场竞争力。
政策表述与事项
-/
def check_eddd041e01e6_21 : Rule := ⟨"", [.encourage, .support], .none, "冰雪装备制造企业开展技术创新和产品研发，提高冰雪装备的国产化水平和市场竞争力"⟩
theorem rule_eddd041e01e6_21 (e : Evidence) (cs : List Claim) :
    review check_eddd041e01e6_21 e cs = .matchesText ↔ applies check_eddd041e01e6_21 e cs :=
  matches_iff check_eddd041e01e6_21 e cs
example : tests check_eddd041e01e6_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《七台河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f
原文节选
第十一条（节选）　鼓励全民上冰雪，扩大短道速滑项目优势，发展冰雪文化，以优势项目和特色文化提升城市文明程度。
政策表述与事项
-/
def check_eeaafe91fb3f_11 : Rule := ⟨"", [.encourage], .none, "全民上冰雪，扩大短道速滑项目优势，发展冰雪文化，以优势项目和特色文化提升城市文明程度"⟩
theorem rule_eeaafe91fb3f_11 (e : Evidence) (cs : List Claim) :
    review check_eeaafe91fb3f_11 e cs = .matchesText ↔ applies check_eeaafe91fb3f_11 e cs :=
  matches_iff check_eeaafe91fb3f_11 e cs
example : tests check_eeaafe91fb3f_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《七台河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f
原文节选
第二十二条（节选）　鼓励公民和相关部门通过网络媒体等多种方式宣传文明行为，提高全社会文明意识。
政策表述与事项
-/
def check_eeaafe91fb3f_22 : Rule := ⟨"", [.encourage], .none, "公民和相关部门通过网络媒体等多种方式宣传文明行为，提高全社会文明意识"⟩
theorem rule_eeaafe91fb3f_22 (e : Evidence) (cs : List Claim) :
    review check_eeaafe91fb3f_22 e cs = .matchesText ↔ applies check_eeaafe91fb3f_22 e cs :=
  matches_iff check_eeaafe91fb3f_22 e cs
example : tests check_eeaafe91fb3f_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《七台河市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3ffcc155ca1
原文节选
第十九条（节选）　鼓励具备条件的各类机关事业单位、国有企业办公场所在非工作时间和节假日向社会开放停车设施，具体办法由市、县（区）人民政府制定。
政策表述与资格
-/
def check_db33760e3529_19 : Rule := ⟨"", [.encourage], .qualification "具备条件的", "各类机关事业单位、国有企业办公场所在非工作时间和节假日向社会开放停车设施，具体办法由市、县（区）人民政府制定"⟩
theorem rule_db33760e3529_19 (e : Evidence) (cs : List Claim) :
    review check_db33760e3529_19 e cs = .matchesText ↔ applies check_db33760e3529_19 e cs :=
  matches_iff check_db33760e3529_19 e cs
example : tests check_db33760e3529_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《七台河市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c05f4d6c75
原文节选
第二十三条（节选）　鼓励和支持社会力量参与煤矸石污染环境防治工作，并按照国家有关规定给予政策扶持。
政策表述与事项
-/
def check_2a112754cd8e_23 : Rule := ⟨"", [.encourage, .support], .none, "社会力量参与煤矸石污染环境防治工作，并按照国家有关规定给予政策扶持"⟩
theorem rule_2a112754cd8e_23 (e : Evidence) (cs : List Claim) :
    review check_2a112754cd8e_23 e cs = .matchesText ↔ applies check_2a112754cd8e_23 e cs :=
  matches_iff check_2a112754cd8e_23 e cs
example : tests check_2a112754cd8e_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文节选
第十六条（节选）　鼓励、引导村民使用电能、天然气、太阳能等清洁能源。
政策表述与事项
-/
def check_e0e6eb9a73f8_16 : Rule := ⟨"", [.encourage, .guide], .none, "村民使用电能、天然气、太阳能等清洁能源"⟩
theorem rule_e0e6eb9a73f8_16 (e : Evidence) (cs : List Claim) :
    review check_e0e6eb9a73f8_16 e cs = .matchesText ↔ applies check_e0e6eb9a73f8_16 e cs :=
  matches_iff check_e0e6eb9a73f8_16 e cs
example : tests check_e0e6eb9a73f8_16 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文节选
第二十五条（节选）　鼓励支持建设符合环保要求的畜禽粪污集中收集点，实现就地有效处置，促进资源化利用。
政策表述与事项
-/
def check_e0e6eb9a73f8_25 : Rule := ⟨"", [.encourage, .support], .none, "建设符合环保要求的畜禽粪污集中收集点，实现就地有效处置，促进资源化利用"⟩
theorem rule_e0e6eb9a73f8_25 (e : Evidence) (cs : List Claim) :
    review check_e0e6eb9a73f8_25 e cs = .matchesText ↔ applies check_e0e6eb9a73f8_25 e cs :=
  matches_iff check_e0e6eb9a73f8_25 e cs
example : tests check_e0e6eb9a73f8_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
