import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文节选
第十三条（节选）　市卫生健康部门、残疾人联合会应当会同教育、民政、数据管理等部门在卫生健康管理信息系统的基础上，建立孤独症儿童健康数字档案，并实行一人一档；
并列行为核对
-/
def check_1cb202aeb7f6_13 : Rule := ⟨"市卫生健康部门、残疾人联合会", "会同教育、民政、数据管理等部门在卫生健康管理信息系统的基础上，建立孤独症儿童健康数字档案", .none, "实行一人一档"⟩
theorem rule_1cb202aeb7f6_13 (e : Evidence) :
    review check_1cb202aeb7f6_13 e = .met ↔ fulfilled check_1cb202aeb7f6_13 e :=
  met_iff check_1cb202aeb7f6_13 e
example : tests check_1cb202aeb7f6_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第十七条（节选）　城市雕塑、街景小品以及其他景观设施应当内容健康，造型、风格、色彩与周边环境相协调，并保持整洁、美观。
并列行为核对
-/
def check_b6387b71898a_17 : Rule := ⟨"城市雕塑、街景小品以及其他景观设施", "内容健康，造型、风格、色彩与周边环境相协调", .none, "保持整洁、美观"⟩
theorem rule_b6387b71898a_17 (e : Evidence) :
    review check_b6387b71898a_17 e = .met ↔ fulfilled check_b6387b71898a_17 e :=
  met_iff check_b6387b71898a_17 e
example : tests check_b6387b71898a_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《泉州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8
原文节选
第十四条（节选）　保护区域内的建设工程进行招标时，招标文件应当载明施工中发现海丝史迹及时向文物行政主管部门报告并采取有关措施的要求。
并列行为核对
-/
def check_65606d3832da_14 : Rule := ⟨"保护区域内的建设工程进行招标时，招标文件", "载明施工中发现海丝史迹及时向文物行政主管部门报告", .none, "采取有关措施的要求"⟩
theorem rule_65606d3832da_14 (e : Evidence) :
    review check_65606d3832da_14 e = .met ↔ fulfilled check_65606d3832da_14 e :=
  met_iff check_65606d3832da_14 e
example : tests check_65606d3832da_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
