import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《枣庄市中小学校幼儿园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
原文节选
第二十六条（节选）　城市管理部门以及燃气、热力、电力、通信、供（排）水等单位应当按照各自职责对学校周边道路地下管网、井盖、沟盖、雨箅等进行巡查和维护。
行动与明示依据核对
-/
def check_97450335b7fc_26 : Rule := ⟨"城市管理部门以及燃气、热力、电力、通信、供（排）水等单位", .reference, "按照各自职责", "对学校周边道路地下管网、井盖、沟盖、雨箅等进行巡查和维护"⟩
theorem rule_97450335b7fc_26 (e : Evidence) :
    review check_97450335b7fc_26 e = .met ↔ fulfilled check_97450335b7fc_26 e :=
  met_iff check_97450335b7fc_26 e
example : tests check_97450335b7fc_26 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第二十三条（节选）　因突发事件造成市场主体普遍性生产经营困难的，市、区（市）人民政府应当依法采取救助、补偿、减免等帮扶措施，
行动合法性核对
-/
def check_41a42e14d482_23 : Rule := ⟨"因突发事件造成市场主体普遍性生产经营困难的，市、区（市）人民政府", .lawful, "依法", "采取救助、补偿、减免等帮扶措施"⟩
theorem rule_41a42e14d482_23 (e : Evidence) :
    review check_41a42e14d482_23 e = .met ↔ fulfilled check_41a42e14d482_23 e :=
  met_iff check_41a42e14d482_23 e
example : tests check_41a42e14d482_23 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第十五条（节选）　农村公路建设项目的勘察、设计、施工和监理，符合法定招标条件的，应当依法进行招标。
行动合法性核对
-/
def check_896bd4a8338d_15 : Rule := ⟨"农村公路建设项目的勘察、设计、施工和监理，符合法定招标条件的，", .lawful, "依法", "进行招标"⟩
theorem rule_896bd4a8338d_15 (e : Evidence) :
    review check_896bd4a8338d_15 e = .met ↔ fulfilled check_896bd4a8338d_15 e :=
  met_iff check_896bd4a8338d_15 e
example : tests check_896bd4a8338d_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第四十九条（节选）　财政、审计等部门应当依法对农村公路建设、养护资金的使用情况进行监督检查。
行动合法性核对
-/
def check_896bd4a8338d_49 : Rule := ⟨"财政、审计等部门", .lawful, "依法", "对农村公路建设、养护资金的使用情况进行监督检查"⟩
theorem rule_896bd4a8338d_49 (e : Evidence) :
    review check_896bd4a8338d_49 e = .met ↔ fulfilled check_896bd4a8338d_49 e :=
  met_iff check_896bd4a8338d_49 e
example : tests check_896bd4a8338d_49 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第五十五条（节选）　编制立法规划和年度立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_1a1ff0c24bb8_55 : Rule := ⟨"编制立法规划和年度立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_1a1ff0c24bb8_55 (e : Evidence) :
    review check_1a1ff0c24bb8_55 e = .met ↔ fulfilled check_1a1ff0c24bb8_55 e :=
  met_iff check_1a1ff0c24bb8_55 e
example : tests check_1a1ff0c24bb8_55 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第五十六条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草工作；
行动时效性核对
-/
def check_1a1ff0c24bb8_56 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_1a1ff0c24bb8_56 (e : Evidence) :
    review check_1a1ff0c24bb8_56 e = .met ↔ fulfilled check_1a1ff0c24bb8_56 e :=
  met_iff check_1a1ff0c24bb8_56 e
example : tests check_1a1ff0c24bb8_56 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文节选
第十五条（节选）　建设项目附属绿化工程应当按照经批准的设计方案进行施工。
行动与明示依据核对
-/
def check_51c709f4ad2e_15 : Rule := ⟨"建设项目附属绿化工程", .reference, "按照经批准的设计方案", "进行施工"⟩
theorem rule_51c709f4ad2e_15 (e : Evidence) :
    review check_51c709f4ad2e_15 e = .met ↔ fulfilled check_51c709f4ad2e_15 e :=
  met_iff check_51c709f4ad2e_15 e
example : tests check_51c709f4ad2e_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文节选
第二十六条（节选）　养护管理责任人应当按照养护技术规范实施养护并做好记录。
行动与明示依据核对
-/
def check_51c709f4ad2e_26 : Rule := ⟨"养护管理责任人", .reference, "按照养护技术规范", "实施养护并做好记录"⟩
theorem rule_51c709f4ad2e_26 (e : Evidence) :
    review check_51c709f4ad2e_26 e = .met ↔ fulfilled check_51c709f4ad2e_26 e :=
  met_iff check_51c709f4ad2e_26 e
example : tests check_51c709f4ad2e_26 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第十八条（节选）　市、区（市）人民政府应当按照有关规定规范设立大运河文化遗产的保护标志和界桩。
行动与明示依据核对
-/
def check_fbddfb168f8a_18 : Rule := ⟨"市、区（市）人民政府", .reference, "按照有关规定", "规范设立大运河文化遗产的保护标志和界桩"⟩
theorem rule_fbddfb168f8a_18 (e : Evidence) :
    review check_fbddfb168f8a_18 e = .met ↔ fulfilled check_fbddfb168f8a_18 e :=
  met_iff check_fbddfb168f8a_18 e
example : tests check_fbddfb168f8a_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第二十九条（节选）　村民委员会、居民委员会、业主委员会、行业协会应当依法制定村规民约、社区公约、业主规约、行业规范，
行动合法性核对
-/
def check_47f0f1481999_29 : Rule := ⟨"村民委员会、居民委员会、业主委员会、行业协会", .lawful, "依法", "制定村规民约、社区公约、业主规约、行业规范"⟩
theorem rule_47f0f1481999_29 (e : Evidence) :
    review check_47f0f1481999_29 e = .met ↔ fulfilled check_47f0f1481999_29 e :=
  met_iff check_47f0f1481999_29 e
example : tests check_47f0f1481999_29 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第三十条（节选）　农业农村、市场监督管理部门和林业主管部门应当严格执行农产品承诺达标合格证制度，
办理程度核对
-/
def check_48e95e2d42da_30 : Rule := ⟨"农业农村、市场监督管理部门和林业主管部门", .quality, "严格", "执行农产品承诺达标合格证制度"⟩
theorem rule_48e95e2d42da_30 (e : Evidence) :
    review check_48e95e2d42da_30 e = .met ↔ fulfilled check_48e95e2d42da_30 e :=
  met_iff check_48e95e2d42da_30 e
example : tests check_48e95e2d42da_30 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《枣庄市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186353b43b12270
原文节选
第六条（节选）　村民、居民应当依法配合做好基础数据、动态信息采集等网格化服务管理工作。
行动合法性核对
-/
def check_6cfade724379_6 : Rule := ⟨"村民、居民", .lawful, "依法", "配合做好基础数据、动态信息采集等网格化服务管理工作"⟩
theorem rule_6cfade724379_6 (e : Evidence) :
    review check_6cfade724379_6 e = .met ↔ fulfilled check_6cfade724379_6 e :=
  met_iff check_6cfade724379_6 e
example : tests check_6cfade724379_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
