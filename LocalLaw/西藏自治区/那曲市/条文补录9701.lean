import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
原文节选
第十四条（节选）　常务委员会办事机构应当督促市人民政府及其有关部门、市监察委员会、市中级人民法院、市人民检察院在规定期限内提供有关会议材料。
应为事项正反记录核对
-/
def check_a5cd4a92aa86_14 : Rule :=
  ⟨"常务委员会办事机构", .duty, "督促市人民政府及其有关部门、市监察委员会、市中级人民法院、市人民检察院在规定期限内提供有关会议材料"⟩
theorem rule_a5cd4a92aa86_14 (e : Evidence) :
    (review check_a5cd4a92aa86_14 e = present check_a5cd4a92aa86_14.mode ↔ eligible check_a5cd4a92aa86_14 e ∧
      e.confirms check_a5cd4a92aa86_14.conduct = .yes ∧ e.refutes check_a5cd4a92aa86_14.conduct = .no) ∧
    (review check_a5cd4a92aa86_14 e = absent check_a5cd4a92aa86_14.mode ↔ eligible check_a5cd4a92aa86_14 e ∧
      e.confirms check_a5cd4a92aa86_14.conduct = .no ∧ e.refutes check_a5cd4a92aa86_14.conduct = .yes) ∧
    (review check_a5cd4a92aa86_14 e = .conflict ↔ eligible check_a5cd4a92aa86_14 e ∧
      e.confirms check_a5cd4a92aa86_14.conduct = .yes ∧ e.refutes check_a5cd4a92aa86_14.conduct = .yes) :=
  outcomes check_a5cd4a92aa86_14 e
example : tests check_a5cd4a92aa86_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第六条（节选）　立法应当倡导和弘扬社会主义核心价值观，铸牢中华民族共同体意识、推进中华民族共同体建设，维护国家统一、民族团结和社会稳定。
应为事项正反记录核对
-/
def check_ad4a4313dbf9_6 : Rule :=
  ⟨"立法", .duty, "倡导和弘扬社会主义核心价值观，铸牢中华民族共同体意识、推进中华民族共同体建设，维护国家统一、民族团结和社会稳定"⟩
theorem rule_ad4a4313dbf9_6 (e : Evidence) :
    (review check_ad4a4313dbf9_6 e = present check_ad4a4313dbf9_6.mode ↔ eligible check_ad4a4313dbf9_6 e ∧
      e.confirms check_ad4a4313dbf9_6.conduct = .yes ∧ e.refutes check_ad4a4313dbf9_6.conduct = .no) ∧
    (review check_ad4a4313dbf9_6 e = absent check_ad4a4313dbf9_6.mode ↔ eligible check_ad4a4313dbf9_6 e ∧
      e.confirms check_ad4a4313dbf9_6.conduct = .no ∧ e.refutes check_ad4a4313dbf9_6.conduct = .yes) ∧
    (review check_ad4a4313dbf9_6 e = .conflict ↔ eligible check_ad4a4313dbf9_6 e ∧
      e.confirms check_ad4a4313dbf9_6.conduct = .yes ∧ e.refutes check_ad4a4313dbf9_6.conduct = .yes) :=
  outcomes check_ad4a4313dbf9_6 e
example : tests check_ad4a4313dbf9_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第三十七条（节选）　市人民代表大会常务委员会组成人员在市人民代表大会常务委员会会议审议地方性法规案前，应当对地方性法规案进行研究，参加有关的调查研究活动，准备审议意见。
应为事项正反记录核对
-/
def check_ad4a4313dbf9_37 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员在市人民代表大会常务委员会会议审议地方性法规案前，", .duty, "对地方性法规案进行研究，参加有关的调查研究活动，准备审议意见"⟩
theorem rule_ad4a4313dbf9_37 (e : Evidence) :
    (review check_ad4a4313dbf9_37 e = present check_ad4a4313dbf9_37.mode ↔ eligible check_ad4a4313dbf9_37 e ∧
      e.confirms check_ad4a4313dbf9_37.conduct = .yes ∧ e.refutes check_ad4a4313dbf9_37.conduct = .no) ∧
    (review check_ad4a4313dbf9_37 e = absent check_ad4a4313dbf9_37.mode ↔ eligible check_ad4a4313dbf9_37 e ∧
      e.confirms check_ad4a4313dbf9_37.conduct = .no ∧ e.refutes check_ad4a4313dbf9_37.conduct = .yes) ∧
    (review check_ad4a4313dbf9_37 e = .conflict ↔ eligible check_ad4a4313dbf9_37 e ∧
      e.confirms check_ad4a4313dbf9_37.conduct = .yes ∧ e.refutes check_ad4a4313dbf9_37.conduct = .yes) :=
  outcomes check_ad4a4313dbf9_37 e
example : tests check_ad4a4313dbf9_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第六十七条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_ad4a4313dbf9_67 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_ad4a4313dbf9_67 (e : Evidence) :
    (review check_ad4a4313dbf9_67 e = present check_ad4a4313dbf9_67.mode ↔ eligible check_ad4a4313dbf9_67 e ∧
      e.confirms check_ad4a4313dbf9_67.conduct = .yes ∧ e.refutes check_ad4a4313dbf9_67.conduct = .no) ∧
    (review check_ad4a4313dbf9_67 e = absent check_ad4a4313dbf9_67.mode ↔ eligible check_ad4a4313dbf9_67 e ∧
      e.confirms check_ad4a4313dbf9_67.conduct = .no ∧ e.refutes check_ad4a4313dbf9_67.conduct = .yes) ∧
    (review check_ad4a4313dbf9_67 e = .conflict ↔ eligible check_ad4a4313dbf9_67 e ∧
      e.confirms check_ad4a4313dbf9_67.conduct = .yes ∧ e.refutes check_ad4a4313dbf9_67.conduct = .yes) :=
  outcomes check_ad4a4313dbf9_67 e
example : tests check_ad4a4313dbf9_67 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《那曲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db
原文节选
第二十八条（节选）　国家机关、人民团体、企业事业单位及其他组织应当积极响应文明单位创建，突出政治引领、弘扬主流价值、推进道德建设、强化为民服务、履行社会职责、建设优美环境，支持新时代文明实践工作开展，建立健全志愿服务工作机制和队伍，广泛参与文明城市创建活动。
应为事项正反记录核对
-/
def check_ab5c970de08e_28 : Rule :=
  ⟨"国家机关、人民团体、企业事业单位及其他组织", .duty, "积极响应文明单位创建，突出政治引领、弘扬主流价值、推进道德建设、强化为民服务、履行社会职责、建设优美环境，支持新时代文明实践工作开展，建立健全志愿服务工作机制和队伍，广泛参与文明城市创建活动"⟩
theorem rule_ab5c970de08e_28 (e : Evidence) :
    (review check_ab5c970de08e_28 e = present check_ab5c970de08e_28.mode ↔ eligible check_ab5c970de08e_28 e ∧
      e.confirms check_ab5c970de08e_28.conduct = .yes ∧ e.refutes check_ab5c970de08e_28.conduct = .no) ∧
    (review check_ab5c970de08e_28 e = absent check_ab5c970de08e_28.mode ↔ eligible check_ab5c970de08e_28 e ∧
      e.confirms check_ab5c970de08e_28.conduct = .no ∧ e.refutes check_ab5c970de08e_28.conduct = .yes) ∧
    (review check_ab5c970de08e_28 e = .conflict ↔ eligible check_ab5c970de08e_28 e ∧
      e.confirms check_ab5c970de08e_28.conduct = .yes ∧ e.refutes check_ab5c970de08e_28.conduct = .yes) :=
  outcomes check_ab5c970de08e_28 e
example : tests check_ab5c970de08e_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文节选
第四条（节选）　饮用水水源地保护应当有利于铸牢中华民族共同体意识、推进中华民族共同体建设，坚持保护优先、系统治理、公众参与、损害担责的原则。
应为事项正反记录核对
-/
def check_fad54f77c27e_4 : Rule :=
  ⟨"饮用水水源地保护", .duty, "有利于铸牢中华民族共同体意识、推进中华民族共同体建设，坚持保护优先、系统治理、公众参与、损害担责的原则"⟩
theorem rule_fad54f77c27e_4 (e : Evidence) :
    (review check_fad54f77c27e_4 e = present check_fad54f77c27e_4.mode ↔ eligible check_fad54f77c27e_4 e ∧
      e.confirms check_fad54f77c27e_4.conduct = .yes ∧ e.refutes check_fad54f77c27e_4.conduct = .no) ∧
    (review check_fad54f77c27e_4 e = absent check_fad54f77c27e_4.mode ↔ eligible check_fad54f77c27e_4 e ∧
      e.confirms check_fad54f77c27e_4.conduct = .no ∧ e.refutes check_fad54f77c27e_4.conduct = .yes) ∧
    (review check_fad54f77c27e_4 e = .conflict ↔ eligible check_fad54f77c27e_4 e ∧
      e.confirms check_fad54f77c27e_4.conduct = .yes ∧ e.refutes check_fad54f77c27e_4.conduct = .yes) :=
  outcomes check_fad54f77c27e_4 e
example : tests check_fad54f77c27e_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
