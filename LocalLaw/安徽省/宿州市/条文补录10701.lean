import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文节选
第二十一条（节选）　公园内各类标识的文字、图形应当规范清晰、整洁完备。
主语或事项与履行记录
-/
def check_ad63e44c3c02_21 : Rule :=
  ⟨"公园内各类标识的文字、图形", .subject, "应当规范清晰、整洁完备"⟩
theorem rule_ad63e44c3c02_21 (e : Evidence) :
    review check_ad63e44c3c02_21 e = .supports ↔ e.scope check_ad63e44c3c02_21.lead = .yes ∧
      e.subject check_ad63e44c3c02_21.lead = .yes ∧ frameMatches check_ad63e44c3c02_21 e = .yes ∧ e.excepted = .no ∧
      found check_ad63e44c3c02_21 e true = true ∧ found check_ad63e44c3c02_21 e false = false :=
  support_iff check_ad63e44c3c02_21 e
example : tests check_ad63e44c3c02_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宿州市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085353ba22d53
原文节选
第七条（节选）　国家机关、人民团体、国有企事业单位应当把节俭用餐作为作风建设的重要内容，建立健全工作机制，预防和制止浪费食品行为。
主语或事项与履行记录
-/
def check_a359bb679691_7 : Rule :=
  ⟨"国家机关、人民团体、国有企事业单位", .subject, "应当把节俭用餐作为作风建设的重要内容，建立健全工作机制，预防和制止浪费食品行为"⟩
theorem rule_a359bb679691_7 (e : Evidence) :
    review check_a359bb679691_7 e = .supports ↔ e.scope check_a359bb679691_7.lead = .yes ∧
      e.subject check_a359bb679691_7.lead = .yes ∧ frameMatches check_a359bb679691_7 e = .yes ∧ e.excepted = .no ∧
      found check_a359bb679691_7 e true = true ∧ found check_a359bb679691_7 e false = false :=
  support_iff check_a359bb679691_7 e
example : tests check_a359bb679691_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第二十三条（节选）　市、县（区）宣传、党史研究、档案等部门和社科研究、党校（行政学院）、高校等机构，以及淮海战役红色资源相关管理单位应当联合建立淮海战役红色资源理论研究专家库，汇聚专业力量，深化理论研究，构建学术交流体系，为挖掘淮海战役红色资源的历史价值和时代内涵提供理论支撑。
主语或事项与履行记录
-/
def check_194f2de6a466_23 : Rule :=
  ⟨"市、县（区）宣传、党史研究、档案等部门和社科研究、党校（行政学院）、高校等机构，以及淮海战役红色资源相关管理单位", .subject, "应当联合建立淮海战役红色资源理论研究专家库，汇聚专业力量，深化理论研究，构建学术交流体系，为挖掘淮海战役红色资源的历史价值和时代内涵提供理论支撑"⟩
theorem rule_194f2de6a466_23 (e : Evidence) :
    review check_194f2de6a466_23 e = .supports ↔ e.scope check_194f2de6a466_23.lead = .yes ∧
      e.subject check_194f2de6a466_23.lead = .yes ∧ frameMatches check_194f2de6a466_23 e = .yes ∧ e.excepted = .no ∧
      found check_194f2de6a466_23 e true = true ∧ found check_194f2de6a466_23 e false = false :=
  support_iff check_194f2de6a466_23 e
example : tests check_194f2de6a466_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宿州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b57c461040b
原文节选
第九条（节选）　对存续条件已经消失或者基本消失的代表性项目，市、县（区）人民政府文化和旅游部门应当通过组织开展调查，收集相关资料和实物，建立档案等方式，进行记忆性保护。
主语或事项与履行记录
-/
def check_84a1fb93c52a_9 : Rule :=
  ⟨"对存续条件已经消失或者基本消失的代表性项目，市、县（区）人民政府文化和旅游部门", .subject, "应当通过组织开展调查，收集相关资料和实物，建立档案等方式，进行记忆性保护"⟩
theorem rule_84a1fb93c52a_9 (e : Evidence) :
    review check_84a1fb93c52a_9 e = .supports ↔ e.scope check_84a1fb93c52a_9.lead = .yes ∧
      e.subject check_84a1fb93c52a_9.lead = .yes ∧ frameMatches check_84a1fb93c52a_9 e = .yes ∧ e.excepted = .no ∧
      found check_84a1fb93c52a_9 e true = true ∧ found check_84a1fb93c52a_9 e false = false :=
  support_iff check_84a1fb93c52a_9 e
example : tests check_84a1fb93c52a_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文节选
第七条（节选）　各级河长（湖长）应当分级分段组织领导本行政区域内河流、湖库等饮用水地表水源地的保护工作。
主语或事项与履行记录
-/
def check_3287b0b949c7_7 : Rule :=
  ⟨"各级河长（湖长）", .subject, "应当分级分段组织领导本行政区域内河流、湖库等饮用水地表水源地的保护工作"⟩
theorem rule_3287b0b949c7_7 (e : Evidence) :
    review check_3287b0b949c7_7 e = .supports ↔ e.scope check_3287b0b949c7_7.lead = .yes ∧
      e.subject check_3287b0b949c7_7.lead = .yes ∧ frameMatches check_3287b0b949c7_7 e = .yes ∧ e.excepted = .no ∧
      found check_3287b0b949c7_7 e true = true ∧ found check_3287b0b949c7_7 e false = false :=
  support_iff check_3287b0b949c7_7 e
example : tests check_3287b0b949c7_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
