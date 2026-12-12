import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《双鸭山市中心城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f40449f22a38
原文节选
第七条（节选）　自然资源主管部门负责机动车停车设施用地的审批。
直接负责事项
-/
def check_f8e95ad0b481_7 : Rule := ⟨.direct, "自然资源主管部门", "机动车停车设施用地的审批"⟩
theorem rule_f8e95ad0b481_7 (x : Record) :
    assess check_f8e95ad0b481_7 x = .missing ↔
      x.inScope check_f8e95ad0b481_7.office check_f8e95ad0b481_7.matter = .yes ∧
      allocation check_f8e95ad0b481_7 x = .yes ∧ x.performed check_f8e95ad0b481_7.office check_f8e95ad0b481_7.matter = .no :=
  missing_iff _ _
example : tests check_f8e95ad0b481_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第五十七条（节选）　常务委员会法制工作机构负责地方性法规编纂、译审的具体工作。
直接负责事项
-/
def check_51f6c3c38542_57 : Rule := ⟨.direct, "常务委员会法制工作机构", "地方性法规编纂、译审的具体工作"⟩
theorem rule_51f6c3c38542_57 (x : Record) :
    assess check_51f6c3c38542_57 x = .missing ↔
      x.inScope check_51f6c3c38542_57.office check_51f6c3c38542_57.matter = .yes ∧
      allocation check_51f6c3c38542_57 x = .yes ∧ x.performed check_51f6c3c38542_57.office check_51f6c3c38542_57.matter = .no :=
  missing_iff _ _
example : tests check_51f6c3c38542_57 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第六十二条（节选）　市人民代表大会专门委员会、常务委员会法制工作机构应当根据各自职责范围，分别对有关地方性法规定期进行清理。
职责分工事项
-/
def check_51f6c3c38542_62 : Rule := ⟨.allocated, "市人民代表大会专门委员会、常务委员会法制工作机构", "分别对有关地方性法规定期进行清理"⟩
theorem rule_51f6c3c38542_62 (x : Record) :
    assess check_51f6c3c38542_62 x = .missing ↔
      x.inScope check_51f6c3c38542_62.office check_51f6c3c38542_62.matter = .yes ∧
      allocation check_51f6c3c38542_62 x = .yes ∧ x.performed check_51f6c3c38542_62.office check_51f6c3c38542_62.matter = .no :=
  missing_iff _ _
example : tests check_51f6c3c38542_62 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《双鸭山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08
原文节选
第五条（节选）　市、县（区）人民政府有关部门按照各自职责做好文明行为促进工作。
职责分工事项
-/
def check_bfd708fa97c9_5 : Rule := ⟨.allocated, "市、县（区）人民政府有关部门", "做好文明行为促进工作"⟩
theorem rule_bfd708fa97c9_5 (x : Record) :
    assess check_bfd708fa97c9_5 x = .missing ↔
      x.inScope check_bfd708fa97c9_5.office check_bfd708fa97c9_5.matter = .yes ∧
      allocation check_bfd708fa97c9_5 x = .yes ∧ x.performed check_bfd708fa97c9_5.office check_bfd708fa97c9_5.matter = .no :=
  missing_iff _ _
example : tests check_bfd708fa97c9_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《双鸭山市赫哲族鱼皮技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a006a146d51a2
原文节选
第七条（节选）　市、县人民政府文化广电和旅游主管部门负责赫哲族鱼皮技艺的保护利用、传承发展和监督管理工作。
直接负责事项
-/
def check_deaf38dfb11d_7 : Rule := ⟨.direct, "市、县人民政府文化广电和旅游主管部门", "赫哲族鱼皮技艺的保护利用、传承发展和监督管理工作"⟩
theorem rule_deaf38dfb11d_7 (x : Record) :
    assess check_deaf38dfb11d_7 x = .missing ↔
      x.inScope check_deaf38dfb11d_7.office check_deaf38dfb11d_7.matter = .yes ∧
      allocation check_deaf38dfb11d_7 x = .yes ∧ x.performed check_deaf38dfb11d_7.office check_deaf38dfb11d_7.matter = .no :=
  missing_iff _ _
example : tests check_deaf38dfb11d_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《双鸭山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185852b664116a5
原文节选
第五条（节选）　市、县（区）人民政府负责本行政区域内餐厨垃圾管理工作的领导和组织协调。
直接负责事项
-/
def check_0a4ac5aa7591_5 : Rule := ⟨.direct, "市、县（区）人民政府", "本行政区域内餐厨垃圾管理工作的领导和组织协调"⟩
theorem rule_0a4ac5aa7591_5 (x : Record) :
    assess check_0a4ac5aa7591_5 x = .missing ↔
      x.inScope check_0a4ac5aa7591_5.office check_0a4ac5aa7591_5.matter = .yes ∧
      allocation check_0a4ac5aa7591_5 x = .yes ∧ x.performed check_0a4ac5aa7591_5.office check_0a4ac5aa7591_5.matter = .no :=
  missing_iff _ _
example : tests check_0a4ac5aa7591_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
