import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第四十八条（节选）　提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_6afa2c987780_48 : Rule := ⟨"提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_6afa2c987780_48 (e : Evidence) :
    review check_6afa2c987780_48 e = .met ↔ fulfilled check_6afa2c987780_48 e :=
  met_iff check_6afa2c987780_48 e
example : tests check_6afa2c987780_48 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《绥化市保护松花江新发饮用水水源规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a72e57a56e2
原文节选
第七条（节选）　生态环境等有关部门应当公布举报电话，及时调查处理举报案件，并将处理情况反馈实名举报人。
并列行为核对
-/
def check_bd0653492104_7 : Rule := ⟨"生态环境等有关部门", "公布举报电话，及时调查处理举报案件", .none, "将处理情况反馈实名举报人"⟩
theorem rule_bd0653492104_7 (e : Evidence) :
    review check_bd0653492104_7 e = .met ↔ fulfilled check_bd0653492104_7 e :=
  met_iff check_bd0653492104_7 e
example : tests check_bd0653492104_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文节选
第二十四条（节选）　设置单位和责任人应当加强维护和管理，保持设施完好并且按照规定的时间开启和关闭。
并列行为核对
-/
def check_210b5451dcb0_24 : Rule := ⟨"设置单位和责任人", "加强维护和管理，保持设施完好", .none, "按照规定的时间开启和关闭"⟩
theorem rule_210b5451dcb0_24 (e : Evidence) :
    review check_210b5451dcb0_24 e = .met ↔ fulfilled check_210b5451dcb0_24 e :=
  met_iff check_210b5451dcb0_24 e
example : tests check_210b5451dcb0_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文节选
第二十七条（节选）　停车分区应当在综合考虑人口分布、就业岗位、土地开发强度、公共交通服务水平、道路交通承载能力和运行状况、停车设施使用特征等基础上进行划分，并实行不同区域停车服务级差收费；
并列行为核对
-/
def check_ccd3b0747a7a_27 : Rule := ⟨"停车分区", "在综合考虑人口分布、就业岗位、土地开发强度、公共交通服务水平、道路交通承载能力和运行状况、停车设施使用特征等基础上进行划分", .none, "实行不同区域停车服务级差收费"⟩
theorem rule_ccd3b0747a7a_27 (e : Evidence) :
    review check_ccd3b0747a7a_27 e = .met ↔ fulfilled check_ccd3b0747a7a_27 e :=
  met_iff check_ccd3b0747a7a_27 e
example : tests check_ccd3b0747a7a_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
