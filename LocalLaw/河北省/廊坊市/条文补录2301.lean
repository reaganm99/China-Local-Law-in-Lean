import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《廊坊市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179076241695f6a
原文节选
第十七条（节选）　养犬人应当承担犬只狂犬病免疫、电子身份标识、管理服务费用和无害化处理费用，具体费用标准由市价格主管部门会同市财政主管部门核定并向社会公布。
并列公开核对
-/
def check_c37eababe586_17 : Rule := ⟨"养犬人", "承担犬只狂犬病免疫、电子身份标识、管理服务费用和无害化处理费用，具体费用标准由市价格主管部门会同市财政主管部门核定", .audience "向社会", "公布"⟩
theorem rule_c37eababe586_17 (e : Evidence) :
    review check_c37eababe586_17 e = .met ↔ fulfilled check_c37eababe586_17 e :=
  met_iff check_c37eababe586_17 e
example : tests check_c37eababe586_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文节选
第二十三条（节选）　农村畜禽养殖户应当建设与饲养规模相适应的畜禽粪污收集、贮存设施并保持运转。
并列行为核对
-/
def check_863980df5f08_23 : Rule := ⟨"农村畜禽养殖户", "建设与饲养规模相适应的畜禽粪污收集、贮存设施", .none, "保持运转"⟩
theorem rule_863980df5f08_23 (e : Evidence) :
    review check_863980df5f08_23 e = .met ↔ fulfilled check_863980df5f08_23 e :=
  met_iff check_863980df5f08_23 e
example : tests check_863980df5f08_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第九条（节选）　因地形、地质等自然条件限制的局部路段，应当经县（市、区）人民政府交通运输主管部门组织并通过技术安全论证后实施。
并列行为核对
-/
def check_3fee6be7c462_9 : Rule := ⟨"因地形、地质等自然条件限制的局部路段，", "经县（市、区）人民政府交通运输主管部门组织", .none, "通过技术安全论证后实施"⟩
theorem rule_3fee6be7c462_9 (e : Evidence) :
    review check_3fee6be7c462_9 e = .met ↔ fulfilled check_3fee6be7c462_9 e :=
  met_iff check_3fee6be7c462_9 e
example : tests check_3fee6be7c462_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《廊坊市加强大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291df63e609b2
原文节选
第九条（节选）　本市储油（气）库、加油（气）站及油（气）罐车应当安装油气回收设施，并保证油气设施正常运行；
并列行为核对
-/
def check_e3cf3aa6b199_9 : Rule := ⟨"本市储油（气）库、加油（气）站及油（气）罐车", "安装油气回收设施", .none, "保证油气设施正常运行"⟩
theorem rule_e3cf3aa6b199_9 (e : Evidence) :
    review check_e3cf3aa6b199_9 e = .met ↔ fulfilled check_e3cf3aa6b199_9 e :=
  met_iff check_e3cf3aa6b199_9 e
example : tests check_e3cf3aa6b199_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《廊坊市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019642c6191b6b16
原文节选
第十一条（节选）　教育设施应当功能分区合理，满足教育教学需要，并按照国家规范配置无障碍设施，
并列行为核对
-/
def check_e347f538f52d_11 : Rule := ⟨"教育设施", "功能分区合理，满足教育教学需要", .none, "按照国家规范配置无障碍设施"⟩
theorem rule_e347f538f52d_11 (e : Evidence) :
    review check_e347f538f52d_11 e = .met ↔ fulfilled check_e347f538f52d_11 e :=
  met_iff check_e347f538f52d_11 e
example : tests check_e347f538f52d_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
