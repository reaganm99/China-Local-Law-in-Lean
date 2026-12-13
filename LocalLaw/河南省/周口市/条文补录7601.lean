import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文节选
第二十六条（节选）　城市规划和建设应当合理安排地上、地下管线的位置及走向。
正向行为及其限定核对
-/
def check_c638dae2c9b7_26 : Rule :=
  ⟨"城市规划和建设", .duty, (some "合理"), "安排", "地上、地下管线的位置及走向"⟩
theorem rule_c638dae2c9b7_26 (e : Evidence) :
    review check_c638dae2c9b7_26 e = .fulfilled ∨ review check_c638dae2c9b7_26 e = .exercised ∨
      review check_c638dae2c9b7_26 e = .prohibited ↔ occurred check_c638dae2c9b7_26 e :=
  event_iff check_c638dae2c9b7_26 e
example : tests check_c638dae2c9b7_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文节选
第十二条（节选）　淮阳龙湖保护区的建设项目应当符合本条例的规定和淮阳龙湖保护的各项规划，
正向行为及其限定核对
-/
def check_9205a9b4e796_12 : Rule :=
  ⟨"淮阳龙湖保护区的建设项目", .duty, none, "符合", "本条例的规定和淮阳龙湖保护的各项规划"⟩
theorem rule_9205a9b4e796_12 (e : Evidence) :
    review check_9205a9b4e796_12 e = .fulfilled ∨ review check_9205a9b4e796_12 e = .exercised ∨
      review check_9205a9b4e796_12 e = .prohibited ↔ occurred check_9205a9b4e796_12 e :=
  event_iff check_9205a9b4e796_12 e
example : tests check_9205a9b4e796_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文节选
第三十七条（节选）　进入淮阳龙湖保护区的人员，应当服从淮阳龙湖管理机构的管理，
正向行为及其限定核对
-/
def check_9205a9b4e796_37 : Rule :=
  ⟨"进入淮阳龙湖保护区的人员，", .duty, none, "服从", "淮阳龙湖管理机构的管理"⟩
theorem rule_9205a9b4e796_37 (e : Evidence) :
    review check_9205a9b4e796_37 e = .fulfilled ∨ review check_9205a9b4e796_37 e = .exercised ∨
      review check_9205a9b4e796_37 e = .prohibited ↔ occurred check_9205a9b4e796_37 e :=
  event_iff check_9205a9b4e796_37 e
example : tests check_9205a9b4e796_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第二十三条（节选）　贾鲁河流域新建、改建、扩建直接或者间接向水体排放污染物的建设项目，应当依法进行生态环境影响评价。
正向行为及其限定核对
-/
def check_d6b620e80e3c_23 : Rule :=
  ⟨"贾鲁河流域新建、改建、扩建直接或者间接向水体排放污染物的建设项目，", .duty, (some "依法"), "进行", "生态环境影响评价"⟩
theorem rule_d6b620e80e3c_23 (e : Evidence) :
    review check_d6b620e80e3c_23 e = .fulfilled ∨ review check_d6b620e80e3c_23 e = .exercised ∨
      review check_d6b620e80e3c_23 e = .prohibited ↔ occurred check_d6b620e80e3c_23 e :=
  event_iff check_d6b620e80e3c_23 e
example : tests check_d6b620e80e3c_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第三十一条（节选）　进入贾鲁河水域的船舶应当使用符合国家标准的能源，
正向行为及其限定核对
-/
def check_d6b620e80e3c_31 : Rule :=
  ⟨"进入贾鲁河水域的船舶", .duty, none, "使用", "符合国家标准的能源"⟩
theorem rule_d6b620e80e3c_31 (e : Evidence) :
    review check_d6b620e80e3c_31 e = .fulfilled ∨ review check_d6b620e80e3c_31 e = .exercised ∨
      review check_d6b620e80e3c_31 e = .prohibited ↔ occurred check_d6b620e80e3c_31 e :=
  event_iff check_d6b620e80e3c_31 e
example : tests check_d6b620e80e3c_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第二十四条（节选）　农高区应当贯彻落实农、高、科建设发展要求，
正向行为及其限定核对
-/
def check_35dabc10bc83_24 : Rule :=
  ⟨"农高区", .duty, none, "贯彻", "落实农、高、科建设发展要求"⟩
theorem rule_35dabc10bc83_24 (e : Evidence) :
    review check_35dabc10bc83_24 e = .fulfilled ∨ review check_35dabc10bc83_24 e = .exercised ∨
      review check_35dabc10bc83_24 e = .prohibited ↔ occurred check_35dabc10bc83_24 e :=
  event_iff check_35dabc10bc83_24 e
example : tests check_35dabc10bc83_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
