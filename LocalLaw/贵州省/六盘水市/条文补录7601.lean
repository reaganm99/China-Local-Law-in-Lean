import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《六盘水市六枝河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06611698d149d
原文节选
第十二条（节选）　六枝河河道治理和基础设施建设，应当符合国土空间、六枝河岸线保护与利用等相关规划，
正向行为及其限定核对
-/
def check_e150380bf383_12 : Rule :=
  ⟨"六枝河河道治理和基础设施建设，", .duty, none, "符合", "国土空间、六枝河岸线保护与利用等相关规划"⟩
theorem rule_e150380bf383_12 (e : Evidence) :
    review check_e150380bf383_12 e = .fulfilled ∨ review check_e150380bf383_12 e = .exercised ∨
      review check_e150380bf383_12 e = .prohibited ↔ occurred check_e150380bf383_12 e :=
  event_iff check_e150380bf383_12 e
example : tests check_e150380bf383_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文节选
第三十一条（节选）　从事生活垃圾收集、运输的服务企业，应当依法取得生活垃圾经营性收集、运输服务许可。
正向行为及其限定核对
-/
def check_df16c6745c49_31 : Rule :=
  ⟨"从事生活垃圾收集、运输的服务企业，", .duty, (some "依法"), "取得", "生活垃圾经营性收集、运输服务许可"⟩
theorem rule_df16c6745c49_31 (e : Evidence) :
    review check_df16c6745c49_31 e = .fulfilled ∨ review check_df16c6745c49_31 e = .exercised ∨
      review check_df16c6745c49_31 e = .prohibited ↔ occurred check_df16c6745c49_31 e :=
  event_iff check_df16c6745c49_31 e
example : tests check_df16c6745c49_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文节选
第三十五条（节选）　从事生活垃圾处理的服务企业，应当依法取得生活垃圾经营性处理服务许可。
正向行为及其限定核对
-/
def check_df16c6745c49_35 : Rule :=
  ⟨"从事生活垃圾处理的服务企业，", .duty, (some "依法"), "取得", "生活垃圾经营性处理服务许可"⟩
theorem rule_df16c6745c49_35 (e : Evidence) :
    review check_df16c6745c49_35 e = .fulfilled ∨ review check_df16c6745c49_35 e = .exercised ∨
      review check_df16c6745c49_35 e = .prohibited ↔ occurred check_df16c6745c49_35 e :=
  event_iff check_df16c6745c49_35 e
example : tests check_df16c6745c49_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《六盘水市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06613adbe6d67
原文节选
第十一条（节选）　在本市行驶的机动车不得排放黑烟等明显可见污染物，
禁止行为与对象同案核对
-/
def check_1967c8443af3_11 : Rule :=
  ⟨"在本市行驶的机动车", .ban, none, "排放", "黑烟等明显可见污染物"⟩
theorem rule_1967c8443af3_11 (e : Evidence) :
    review check_1967c8443af3_11 e = .fulfilled ∨ review check_1967c8443af3_11 e = .exercised ∨
      review check_1967c8443af3_11 e = .prohibited ↔ occurred check_1967c8443af3_11 e :=
  event_iff check_1967c8443af3_11 e
example : tests check_1967c8443af3_11 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《六盘水市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06613adbe6d67
原文节选
第二十一条（节选）　自然资源、住房城乡建设、交通运输、水务等部门应当督促本行业使用的非道路移动机械所有人或者使用人完成编码登记，
正向行为及其限定核对
-/
def check_1967c8443af3_21 : Rule :=
  ⟨"自然资源、住房城乡建设、交通运输、水务等部门", .duty, none, "督促", "本行业使用的非道路移动机械所有人或者使用人完成编码登记"⟩
theorem rule_1967c8443af3_21 (e : Evidence) :
    review check_1967c8443af3_21 e = .fulfilled ∨ review check_1967c8443af3_21 e = .exercised ∨
      review check_1967c8443af3_21 e = .prohibited ↔ occurred check_1967c8443af3_21 e :=
  event_iff check_1967c8443af3_21 e
example : tests check_1967c8443af3_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文节选
第十一条（节选）　水城河河道治理和基础设施建设，应当服从水城河流域规划，
正向行为及其限定核对
-/
def check_39885dfe01e3_11 : Rule :=
  ⟨"水城河河道治理和基础设施建设，", .duty, none, "服从", "水城河流域规划"⟩
theorem rule_39885dfe01e3_11 (e : Evidence) :
    review check_39885dfe01e3_11 e = .fulfilled ∨ review check_39885dfe01e3_11 e = .exercised ∨
      review check_39885dfe01e3_11 e = .prohibited ↔ occurred check_39885dfe01e3_11 e :=
  event_iff check_39885dfe01e3_11 e
example : tests check_39885dfe01e3_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《六盘水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f003c2701dbf
原文节选
第八条（节选）　海绵城市规划与建设应当保护利用自然生态空间的地形地貌和水系，
正向行为及其限定核对
-/
def check_e478f5c14a75_8 : Rule :=
  ⟨"海绵城市规划与建设", .duty, none, "保护", "利用自然生态空间的地形地貌和水系"⟩
theorem rule_e478f5c14a75_8 (e : Evidence) :
    review check_e478f5c14a75_8 e = .fulfilled ∨ review check_e478f5c14a75_8 e = .exercised ∨
      review check_e478f5c14a75_8 e = .prohibited ↔ occurred check_e478f5c14a75_8 e :=
  event_iff check_e478f5c14a75_8 e
example : tests check_e478f5c14a75_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《六盘水市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0661538062426
原文节选
第十条（节选）　景区建设应当符合资源环境保护要求，
正向行为及其限定核对
-/
def check_d6174c76a2a0_10 : Rule :=
  ⟨"景区建设", .duty, none, "符合", "资源环境保护要求"⟩
theorem rule_d6174c76a2a0_10 (e : Evidence) :
    review check_d6174c76a2a0_10 e = .fulfilled ∨ review check_d6174c76a2a0_10 e = .exercised ∨
      review check_d6174c76a2a0_10 e = .prohibited ↔ occurred check_d6174c76a2a0_10 e :=
  event_iff check_d6174c76a2a0_10 e
example : tests check_d6174c76a2a0_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
