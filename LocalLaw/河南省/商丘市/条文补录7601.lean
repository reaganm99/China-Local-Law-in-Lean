import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《商丘古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
原文节选
第二十九条（节选）　归德府古城内的变电站、配电所应当采用户内型。
正向行为及其限定核对
-/
def check_a385226236e7_29 : Rule :=
  ⟨"归德府古城内的变电站、配电所", .duty, none, "采用", "户内型"⟩
theorem rule_a385226236e7_29 (e : Evidence) :
    review check_a385226236e7_29 e = .fulfilled ∨ review check_a385226236e7_29 e = .exercised ∨
      review check_a385226236e7_29 e = .prohibited ↔ occurred check_a385226236e7_29 e :=
  event_iff check_a385226236e7_29 e
example : tests check_a385226236e7_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文节选
第三条（节选）　中小学校、幼儿园规划建设，应当贯彻教育优先发展理念，
正向行为及其限定核对
-/
def check_66a9bb86ca12_3 : Rule :=
  ⟨"中小学校、幼儿园规划建设，", .duty, none, "贯彻", "教育优先发展理念"⟩
theorem rule_66a9bb86ca12_3 (e : Evidence) :
    review check_66a9bb86ca12_3 e = .fulfilled ∨ review check_66a9bb86ca12_3 e = .exercised ∨
      review check_66a9bb86ca12_3 e = .prohibited ↔ occurred check_66a9bb86ca12_3 e :=
  event_iff check_66a9bb86ca12_3 e
example : tests check_66a9bb86ca12_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《商丘市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623fb53f5b89
原文节选
第二十二条（节选）　人大代表联络站的建设和工作经费，应当列入本级政府财政预算予以保障。
正向行为及其限定核对
-/
def check_b7bcab7ca50f_22 : Rule :=
  ⟨"人大代表联络站的建设和工作经费，", .duty, none, "列入", "本级政府财政预算予以保障"⟩
theorem rule_b7bcab7ca50f_22 (e : Evidence) :
    review check_b7bcab7ca50f_22 e = .fulfilled ∨ review check_b7bcab7ca50f_22 e = .exercised ∨
      review check_b7bcab7ca50f_22 e = .prohibited ↔ occurred check_b7bcab7ca50f_22 e :=
  event_iff check_b7bcab7ca50f_22 e
example : tests check_b7bcab7ca50f_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文节选
第三十条（节选）　任何单位和个人应当自觉维护城市公共空间环境卫生秩序，
正向行为及其限定核对
-/
def check_a6c9aa1e22f1_30 : Rule :=
  ⟨"任何单位和个人", .duty, (some "自觉"), "维护", "城市公共空间环境卫生秩序"⟩
theorem rule_a6c9aa1e22f1_30 (e : Evidence) :
    review check_a6c9aa1e22f1_30 e = .fulfilled ∨ review check_a6c9aa1e22f1_30 e = .exercised ∨
      review check_a6c9aa1e22f1_30 e = .prohibited ↔ occurred check_a6c9aa1e22f1_30 e :=
  event_iff check_a6c9aa1e22f1_30 e
example : tests check_a6c9aa1e22f1_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文节选
第三十九条（节选）　居民饲养犬只以及其他宠物不得影响环境卫生，
禁止行为与对象同案核对
-/
def check_a6c9aa1e22f1_39 : Rule :=
  ⟨"居民饲养犬只以及其他宠物", .ban, none, "影响", "环境卫生"⟩
theorem rule_a6c9aa1e22f1_39 (e : Evidence) :
    review check_a6c9aa1e22f1_39 e = .fulfilled ∨ review check_a6c9aa1e22f1_39 e = .exercised ∨
      review check_a6c9aa1e22f1_39 e = .prohibited ↔ occurred check_a6c9aa1e22f1_39 e :=
  event_iff check_a6c9aa1e22f1_39 e
example : tests check_a6c9aa1e22f1_39 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《商丘市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807d179f1087
原文节选
第八条（节选）　市区饮用水水源保护区水质应当达到国家规定的标准。
正向行为及其限定核对
-/
def check_da10778a139f_8 : Rule :=
  ⟨"市区饮用水水源保护区水质", .duty, none, "达到", "国家规定的标准"⟩
theorem rule_da10778a139f_8 (e : Evidence) :
    review check_da10778a139f_8 e = .fulfilled ∨ review check_da10778a139f_8 e = .exercised ∨
      review check_da10778a139f_8 e = .prohibited ↔ occurred check_da10778a139f_8 e :=
  event_iff check_da10778a139f_8 e
example : tests check_da10778a139f_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《商丘市黄河故道湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807d96381d52
原文节选
第二十条（节选）　在全面保护、面积不减、生态功能不受损的前提下，可以合理利用黄河故道湿地资源。
可选行为及其限定核对
-/
def check_7594c013bc0d_20 : Rule :=
  ⟨"在全面保护、面积不减、生态功能不受损的前提下，", .option, (some "合理"), "利用", "黄河故道湿地资源"⟩
theorem rule_7594c013bc0d_20 (e : Evidence) :
    review check_7594c013bc0d_20 e = .fulfilled ∨ review check_7594c013bc0d_20 e = .exercised ∨
      review check_7594c013bc0d_20 e = .prohibited ↔ occurred check_7594c013bc0d_20 e :=
  event_iff check_7594c013bc0d_20 e
example : tests check_7594c013bc0d_20 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

end LocalLaw.Supplement
