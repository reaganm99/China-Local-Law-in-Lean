import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《鹤壁市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405
原文节选
第三条（节选）　卫河保护应当坚持统筹规划、区域协同、预防为主、综合治理、损害担责、局部利益服从全局利益的原则。
原则适用核对
-/
def check_856b8d6d6417_3 : Rule := ⟨"卫河保护", none, .principle, "统筹规划、区域协同、预防为主、综合治理、损害担责、局部利益服从全局利益的原则",
    "统筹规划、区域协同、预防为主、综合治理、损害担责、局部利益服从全局利益的原则", [], none⟩
theorem rule_856b8d6d6417_3 (e : Evidence) :
    review check_856b8d6d6417_3 e = .unmet ↔ gap check_856b8d6d6417_3 e :=
  gap_iff check_856b8d6d6417_3 e
example : tests check_856b8d6d6417_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文节选
第十一条（节选）　在城市道路两侧建（构）筑物外立面或者顶部安装的太阳能板、防护设施、空调外机、遮阳（雨）篷等，以及敷设管线的，应当符合城市容貌标准。
符合要求核对
-/
def check_c9df224107f8_11 : Rule := ⟨"在城市道路两侧建（构）筑物外立面或者顶部安装的太阳能板、防护设施、空调外机、遮阳（雨）篷等，以及敷设管线的，", none, .matchRule, "城市容貌标准",
    "城市容貌标准", [], none⟩
theorem rule_c9df224107f8_11 (e : Evidence) :
    review check_c9df224107f8_11 e = .unmet ↔ gap check_c9df224107f8_11 e :=
  gap_iff check_c9df224107f8_11 e
example : tests check_c9df224107f8_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文节选
第二十七条（节选）　新建、改建、扩建的城市集贸市场、批发市场、小商品市场及其他商业摊区，应当按照有关规定配套建设停车泊位和公共厕所、垃圾容器等环境卫生设施。
依规办理核对
-/
def check_c9df224107f8_27 : Rule := ⟨"新建、改建、扩建的城市集贸市场、批发市场、小商品市场及其他商业摊区，", none, .applyRule, "有关规定",
    "有关规定", [], some "配套建设停车泊位和公共厕所、垃圾容器等环境卫生设施"⟩
theorem rule_c9df224107f8_27 (e : Evidence) :
    review check_c9df224107f8_27 e = .unmet ↔ gap check_c9df224107f8_27 e :=
  gap_iff check_c9df224107f8_27 e
example : tests check_c9df224107f8_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第九条（节选）　市、县（区）人民政府发展改革、自然资源和规划、住房和城乡建设、生态环境、农业农村等行政主管部门应当按照职责范围，科学制定生活垃圾、建筑垃圾、餐厨废弃物及其他城镇废弃物回收处理及再利用规划；
依规办理核对
-/
def check_815670e9a2aa_9 : Rule := ⟨"市、县（区）人民政府发展改革、自然资源和规划、住房和城乡建设、生态环境、农业农村等行政主管部门", none, .applyRule, "职责范围",
    "职责范围", [], some "科学制定生活垃圾、建筑垃圾、餐厨废弃物及其他城镇废弃物回收处理及再利用规划"⟩
theorem rule_815670e9a2aa_9 (e : Evidence) :
    review check_815670e9a2aa_9 e = .unmet ↔ gap check_815670e9a2aa_9 e :=
  gap_iff check_815670e9a2aa_9 e
example : tests check_815670e9a2aa_9 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第三十四条（节选）　道路绿化带、下凹式绿地、植被缓冲带、雨水湿地等应当符合海绵城市技术指标要求。
符合要求核对
-/
def check_815670e9a2aa_34 : Rule := ⟨"道路绿化带、下凹式绿地、植被缓冲带、雨水湿地等", none, .matchRule, "海绵城市技术指标要求",
    "海绵城市技术指标要求", [], none⟩
theorem rule_815670e9a2aa_34 (e : Evidence) :
    review check_815670e9a2aa_34 e = .unmet ↔ gap check_815670e9a2aa_34 e :=
  gap_iff check_815670e9a2aa_34 e
example : tests check_815670e9a2aa_34 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《鹤壁市辛村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185816823860b19
原文节选
第四条（节选）　辛村遗址保护工作应当遵循政府主导、社会参与、科学管理、有效利用、让文物活起来的原则。
原则适用核对
-/
def check_1caf5587da9b_4 : Rule := ⟨"辛村遗址保护工作", none, .principle, "政府主导、社会参与、科学管理、有效利用、让文物活起来的原则",
    "政府主导、社会参与、科学管理、有效利用、让文物活起来的原则", [], none⟩
theorem rule_1caf5587da9b_4 (e : Evidence) :
    review check_1caf5587da9b_4 e = .unmet ↔ gap check_1caf5587da9b_4 e :=
  gap_iff check_1caf5587da9b_4 e
example : tests check_1caf5587da9b_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
