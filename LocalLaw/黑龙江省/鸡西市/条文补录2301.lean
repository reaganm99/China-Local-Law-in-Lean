import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第十三条（节选）　常务委员会法制工作机构编制立法计划和地方立法项目规划储备库目录，应当广泛征集意见，并在《鸡西日报》公告，
并列行为核对
-/
def check_e95efa563557_13 : Rule := ⟨"常务委员会法制工作机构编制立法计划和地方立法项目规划储备库目录，", "广泛征集意见", .none, "在《鸡西日报》公告"⟩
theorem rule_e95efa563557_13 (e : Evidence) :
    review check_e95efa563557_13 e = .met ↔ fulfilled check_e95efa563557_13 e :=
  met_iff check_e95efa563557_13 e
example : tests check_e95efa563557_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第三十八条（节选）　提出地方性法规案，应当同时提交法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_e95efa563557_38 : Rule := ⟨"提出地方性法规案，", "同时提交法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_e95efa563557_38 (e : Evidence) :
    review check_e95efa563557_38 e = .met ↔ fulfilled check_e95efa563557_38 e :=
  met_iff check_e95efa563557_38 e
example : tests check_e95efa563557_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第二十条（节选）　县（市、区）城市管理行政主管部门、街道办事处、镇人民政府应当按照规划设置公共信息栏，供公众发布信息，并负责日常管理和保洁。
并列行为核对
-/
def check_d944cdefc289_20 : Rule := ⟨"县（市、区）城市管理行政主管部门、街道办事处、镇人民政府", "按照规划设置公共信息栏，供公众发布信息", .none, "负责日常管理和保洁"⟩
theorem rule_d944cdefc289_20 (e : Evidence) :
    review check_d944cdefc289_20 e = .met ↔ fulfilled check_d944cdefc289_20 e :=
  met_iff check_d944cdefc289_20 e
example : tests check_d944cdefc289_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
