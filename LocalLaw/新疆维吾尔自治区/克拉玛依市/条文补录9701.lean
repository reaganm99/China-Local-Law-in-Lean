import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第四十三条（节选）　地方性法规草案可以由市人民政府及其有关部门组织起草。
可选事项正反记录核对
-/
def check_cfaec50ad22c_43 : Rule :=
  ⟨"地方性法规草案", .choice, "由市人民政府及其有关部门组织起草"⟩
theorem rule_cfaec50ad22c_43 (e : Evidence) :
    (review check_cfaec50ad22c_43 e = present check_cfaec50ad22c_43.mode ↔ eligible check_cfaec50ad22c_43 e ∧
      e.confirms check_cfaec50ad22c_43.conduct = .yes ∧ e.refutes check_cfaec50ad22c_43.conduct = .no) ∧
    (review check_cfaec50ad22c_43 e = absent check_cfaec50ad22c_43.mode ↔ eligible check_cfaec50ad22c_43 e ∧
      e.confirms check_cfaec50ad22c_43.conduct = .no ∧ e.refutes check_cfaec50ad22c_43.conduct = .yes) ∧
    (review check_cfaec50ad22c_43 e = .conflict ↔ eligible check_cfaec50ad22c_43 e ∧
      e.confirms check_cfaec50ad22c_43.conduct = .yes ∧ e.refutes check_cfaec50ad22c_43.conduct = .yes) :=
  outcomes check_cfaec50ad22c_43 e
example : tests check_cfaec50ad22c_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
原文节选
第二十七条（节选）　建设单位或者个人在建设工程开工前，应当在施工现场醒目位置设置公示牌，公示批准后的建设工程规划许可证载明的主要内容和工程设计方案的总平面图、立面图、整体效果图，并在工程建设期间保持完好，接受社会监督。
应为事项正反记录核对
-/
def check_19c1c03c1a7a_27 : Rule :=
  ⟨"建设单位或者个人在建设工程开工前，", .duty, "在施工现场醒目位置设置公示牌，公示批准后的建设工程规划许可证载明的主要内容和工程设计方案的总平面图、立面图、整体效果图，并在工程建设期间保持完好，接受社会监督"⟩
theorem rule_19c1c03c1a7a_27 (e : Evidence) :
    (review check_19c1c03c1a7a_27 e = present check_19c1c03c1a7a_27.mode ↔ eligible check_19c1c03c1a7a_27 e ∧
      e.confirms check_19c1c03c1a7a_27.conduct = .yes ∧ e.refutes check_19c1c03c1a7a_27.conduct = .no) ∧
    (review check_19c1c03c1a7a_27 e = absent check_19c1c03c1a7a_27.mode ↔ eligible check_19c1c03c1a7a_27 e ∧
      e.confirms check_19c1c03c1a7a_27.conduct = .no ∧ e.refutes check_19c1c03c1a7a_27.conduct = .yes) ∧
    (review check_19c1c03c1a7a_27 e = .conflict ↔ eligible check_19c1c03c1a7a_27 e ∧
      e.confirms check_19c1c03c1a7a_27.conduct = .yes ∧ e.refutes check_19c1c03c1a7a_27.conduct = .yes) :=
  outcomes check_19c1c03c1a7a_27 e
example : tests check_19c1c03c1a7a_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《克拉玛依市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192aebe00557a3e
原文节选
第十条（节选）　举办大型群众性活动的，应当依法取得行政许可，并与公园广场管理机构签订协议，在公园广场内显著位置公告活动的性质、时间和区域。
应为事项正反记录核对
-/
def check_1ef173631a3d_10 : Rule :=
  ⟨"举办大型群众性活动的，", .duty, "依法取得行政许可，并与公园广场管理机构签订协议，在公园广场内显著位置公告活动的性质、时间和区域"⟩
theorem rule_1ef173631a3d_10 (e : Evidence) :
    (review check_1ef173631a3d_10 e = present check_1ef173631a3d_10.mode ↔ eligible check_1ef173631a3d_10 e ∧
      e.confirms check_1ef173631a3d_10.conduct = .yes ∧ e.refutes check_1ef173631a3d_10.conduct = .no) ∧
    (review check_1ef173631a3d_10 e = absent check_1ef173631a3d_10.mode ↔ eligible check_1ef173631a3d_10 e ∧
      e.confirms check_1ef173631a3d_10.conduct = .no ∧ e.refutes check_1ef173631a3d_10.conduct = .yes) ∧
    (review check_1ef173631a3d_10 e = .conflict ↔ eligible check_1ef173631a3d_10 e ∧
      e.confirms check_1ef173631a3d_10.conduct = .yes ∧ e.refutes check_1ef173631a3d_10.conduct = .yes) :=
  outcomes check_1ef173631a3d_10 e
example : tests check_1ef173631a3d_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文节选
第二十九条（节选）　市、区人民政府及其发展和改革部门应当会同有关国家机关、法律法规授权具有管理公共事务职能的组织，建立健全信用主体权益保护制度，完善信用信息异议处理、信用修复等机制，保护信用主体合法权益。
应为事项正反记录核对
-/
def check_7d8aeb5944ad_29 : Rule :=
  ⟨"市、区人民政府及其发展和改革部门", .duty, "会同有关国家机关、法律法规授权具有管理公共事务职能的组织，建立健全信用主体权益保护制度，完善信用信息异议处理、信用修复等机制，保护信用主体合法权益"⟩
theorem rule_7d8aeb5944ad_29 (e : Evidence) :
    (review check_7d8aeb5944ad_29 e = present check_7d8aeb5944ad_29.mode ↔ eligible check_7d8aeb5944ad_29 e ∧
      e.confirms check_7d8aeb5944ad_29.conduct = .yes ∧ e.refutes check_7d8aeb5944ad_29.conduct = .no) ∧
    (review check_7d8aeb5944ad_29 e = absent check_7d8aeb5944ad_29.mode ↔ eligible check_7d8aeb5944ad_29 e ∧
      e.confirms check_7d8aeb5944ad_29.conduct = .no ∧ e.refutes check_7d8aeb5944ad_29.conduct = .yes) ∧
    (review check_7d8aeb5944ad_29 e = .conflict ↔ eligible check_7d8aeb5944ad_29 e ∧
      e.confirms check_7d8aeb5944ad_29.conduct = .yes ∧ e.refutes check_7d8aeb5944ad_29.conduct = .yes) :=
  outcomes check_7d8aeb5944ad_29 e
example : tests check_7d8aeb5944ad_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
