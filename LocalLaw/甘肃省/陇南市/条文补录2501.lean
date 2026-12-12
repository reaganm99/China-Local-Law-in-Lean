import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《陇南市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663
原文节选
第十七条（节选）　市、县（区）人民政府教育部门应当依法保障留守儿童接受和完成义务教育，
行动合法性核对
-/
def check_6181c52bb955_17 : Rule := ⟨"市、县（区）人民政府教育部门", .lawful, "依法", "保障留守儿童接受和完成义务教育"⟩
theorem rule_6181c52bb955_17 (e : Evidence) :
    review check_6181c52bb955_17 e = .met ↔ fulfilled check_6181c52bb955_17 e :=
  met_iff check_6181c52bb955_17 e
example : tests check_6181c52bb955_17 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陇南市哈达铺红军长征旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187ee96cb2f7a1a
原文节选
第二十条（节选）　宕昌县人民政府应当妥善处理哈达铺红军长征旧址保护开发与群众利益的关系，
办理程度核对
-/
def check_df932d460ccb_20 : Rule := ⟨"宕昌县人民政府", .quality, "妥善", "处理哈达铺红军长征旧址保护开发与群众利益的关系"⟩
theorem rule_df932d460ccb_20 (e : Evidence) :
    review check_df932d460ccb_20 e = .met ↔ fulfilled check_df932d460ccb_20 e :=
  met_iff check_df932d460ccb_20 e
example : tests check_df932d460ccb_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文节选
第十五条（节选）　负责国道、省道、县道、乡村道路、机场、铁路以及高速公路的管理单位应当按照职责分工对沿线路面、排水沟和绿化带进行日常维护、垃圾清扫，
行动与明示依据核对
-/
def check_f6fb202c9c35_15 : Rule := ⟨"负责国道、省道、县道、乡村道路、机场、铁路以及高速公路的管理单位", .reference, "按照职责分工", "对沿线路面、排水沟和绿化带进行日常维护、垃圾清扫"⟩
theorem rule_f6fb202c9c35_15 (e : Evidence) :
    review check_f6fb202c9c35_15 e = .met ↔ fulfilled check_f6fb202c9c35_15 e :=
  met_iff check_f6fb202c9c35_15 e
example : tests check_f6fb202c9c35_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文节选
第十三条（节选）　新建、改建、扩建的公共建筑、商业街区、住宅区等大（中）型建筑应当按照专项规划和建设标准办理建设工程规划许可证，
行动与明示依据核对
-/
def check_0eab1c420efe_13 : Rule := ⟨"新建、改建、扩建的公共建筑、商业街区、住宅区等大（中）型建筑", .reference, "按照专项规划和建设标准", "办理建设工程规划许可证"⟩
theorem rule_0eab1c420efe_13 (e : Evidence) :
    review check_0eab1c420efe_13 e = .met ↔ fulfilled check_0eab1c420efe_13 e :=
  met_iff check_0eab1c420efe_13 e
example : tests check_0eab1c420efe_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文节选
第二十五条（节选）　既有住宅小区内的车位，应当优先满足本小区内业主的需要。
行动优先性核对
-/
def check_0eab1c420efe_25 : Rule := ⟨"既有住宅小区内的车位，", .priority, "优先", "满足本小区内业主的需要"⟩
theorem rule_0eab1c420efe_25 (e : Evidence) :
    review check_0eab1c420efe_25 e = .met ↔ fulfilled check_0eab1c420efe_25 e :=
  met_iff check_0eab1c420efe_25 e
example : tests check_0eab1c420efe_25 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陇南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769
原文节选
第九条（节选）　新闻媒体应当积极开展饮用水水源地保护的公益宣传，
办理程度核对
-/
def check_83f1837a87aa_9 : Rule := ⟨"新闻媒体", .quality, "积极", "开展饮用水水源地保护的公益宣传"⟩
theorem rule_83f1837a87aa_9 (e : Evidence) :
    review check_83f1837a87aa_9 e = .met ↔ fulfilled check_83f1837a87aa_9 e :=
  met_iff check_83f1837a87aa_9 e
example : tests check_83f1837a87aa_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陇南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769
原文节选
第二十二条（节选）　分散式饮用水备用水源地的确定应当充分考虑饮用水质的安全性，
办理程度核对
-/
def check_83f1837a87aa_22 : Rule := ⟨"分散式饮用水备用水源地的确定", .quality, "充分", "考虑饮用水质的安全性"⟩
theorem rule_83f1837a87aa_22 (e : Evidence) :
    review check_83f1837a87aa_22 e = .met ↔ fulfilled check_83f1837a87aa_22 e :=
  met_iff check_83f1837a87aa_22 e
example : tests check_83f1837a87aa_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
