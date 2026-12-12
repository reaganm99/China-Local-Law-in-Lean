import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第十条（节选）　有关专门委员会、常务委员会工作机构以及有关方面应当提前参与法规草案起草工作，
行动时效性核对
-/
def check_4fa823215d34_10 : Rule := ⟨"有关专门委员会、常务委员会工作机构以及有关方面", .timing, "提前", "参与法规草案起草工作"⟩
theorem rule_4fa823215d34_10 (e : Evidence) :
    review check_4fa823215d34_10 e = .met ↔ fulfilled check_4fa823215d34_10 e :=
  met_iff check_4fa823215d34_10 e
example : tests check_4fa823215d34_10 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文节选
第十条（节选）　建设单位在建设工程规划设计阶段，应当充分考虑土石方挖填平衡，
办理程度核对
-/
def check_98cb4917326c_10 : Rule := ⟨"建设单位在建设工程规划设计阶段，", .quality, "充分", "考虑土石方挖填平衡"⟩
theorem rule_98cb4917326c_10 (e : Evidence) :
    review check_98cb4917326c_10 e = .met ↔ fulfilled check_98cb4917326c_10 e :=
  met_iff check_98cb4917326c_10 e
example : tests check_98cb4917326c_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文节选
第十二条（节选）　城市道路、公路、铁路的路基施工和海绵城市建设项目，应当优先使用建筑弃土、弃料作为填垫材料。
行动优先性核对
-/
def check_98cb4917326c_12 : Rule := ⟨"城市道路、公路、铁路的路基施工和海绵城市建设项目，", .priority, "优先", "使用建筑弃土、弃料作为填垫材料"⟩
theorem rule_98cb4917326c_12 (e : Evidence) :
    review check_98cb4917326c_12 e = .met ↔ fulfilled check_98cb4917326c_12 e :=
  met_iff check_98cb4917326c_12 e
example : tests check_98cb4917326c_12 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文节选
第十五条（节选）　工业集聚区内的企业应当依法建设、完善企业废水预处理设施，
行动合法性核对
-/
def check_2abe3c5e78cf_15 : Rule := ⟨"工业集聚区内的企业", .lawful, "依法", "建设、完善企业废水预处理设施"⟩
theorem rule_2abe3c5e78cf_15 (e : Evidence) :
    review check_2abe3c5e78cf_15 e = .met ↔ fulfilled check_2abe3c5e78cf_15 e :=
  met_iff check_2abe3c5e78cf_15 e
example : tests check_2abe3c5e78cf_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《襄阳市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3914044dc5
原文节选
第十三条（节选）　沮漳河流域水资源保护与利用，应当优先满足居民生活用水，
行动优先性核对
-/
def check_44290cc1c61a_13 : Rule := ⟨"沮漳河流域水资源保护与利用，", .priority, "优先", "满足居民生活用水"⟩
theorem rule_44290cc1c61a_13 (e : Evidence) :
    review check_44290cc1c61a_13 e = .met ↔ fulfilled check_44290cc1c61a_13 e :=
  met_iff check_44290cc1c61a_13 e
example : tests check_44290cc1c61a_13 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《襄阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bef03497f9a
原文节选
第十三条（节选）　城市新建区域应当按照海绵城市建设要求进行连片建设和全过程管控，
行动与明示依据核对
-/
def check_bc82e1c760da_13 : Rule := ⟨"城市新建区域", .reference, "按照海绵城市建设要求", "进行连片建设和全过程管控"⟩
theorem rule_bc82e1c760da_13 (e : Evidence) :
    review check_bc82e1c760da_13 e = .met ↔ fulfilled check_bc82e1c760da_13 e :=
  met_iff check_bc82e1c760da_13 e
example : tests check_bc82e1c760da_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
