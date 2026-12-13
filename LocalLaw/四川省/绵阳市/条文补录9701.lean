import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第七条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_72594047bd5b_7 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_72594047bd5b_7 (e : Evidence) :
    (review check_72594047bd5b_7 e = present check_72594047bd5b_7.mode ↔ eligible check_72594047bd5b_7 e ∧
      e.confirms check_72594047bd5b_7.conduct = .yes ∧ e.refutes check_72594047bd5b_7.conduct = .no) ∧
    (review check_72594047bd5b_7 e = absent check_72594047bd5b_7.mode ↔ eligible check_72594047bd5b_7 e ∧
      e.confirms check_72594047bd5b_7.conduct = .no ∧ e.refutes check_72594047bd5b_7.conduct = .yes) ∧
    (review check_72594047bd5b_7 e = .conflict ↔ eligible check_72594047bd5b_7 e ∧
      e.confirms check_72594047bd5b_7.conduct = .yes ∧ e.refutes check_72594047bd5b_7.conduct = .yes) :=
  outcomes check_72594047bd5b_7 e
example : tests check_72594047bd5b_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第三十五条（节选）　地方性法规案在报请主任会议决定列入常务委员会会议议程一个月前，起草单位应当向有关的专门委员会、常务委员会工作机构报送法规草案文本及相关资料。
应为事项正反记录核对
-/
def check_72594047bd5b_35 : Rule :=
  ⟨"地方性法规案在报请主任会议决定列入常务委员会会议议程一个月前，起草单位", .duty, "向有关的专门委员会、常务委员会工作机构报送法规草案文本及相关资料"⟩
theorem rule_72594047bd5b_35 (e : Evidence) :
    (review check_72594047bd5b_35 e = present check_72594047bd5b_35.mode ↔ eligible check_72594047bd5b_35 e ∧
      e.confirms check_72594047bd5b_35.conduct = .yes ∧ e.refutes check_72594047bd5b_35.conduct = .no) ∧
    (review check_72594047bd5b_35 e = absent check_72594047bd5b_35.mode ↔ eligible check_72594047bd5b_35 e ∧
      e.confirms check_72594047bd5b_35.conduct = .no ∧ e.refutes check_72594047bd5b_35.conduct = .yes) ∧
    (review check_72594047bd5b_35 e = .conflict ↔ eligible check_72594047bd5b_35 e ∧
      e.confirms check_72594047bd5b_35.conduct = .yes ∧ e.refutes check_72594047bd5b_35.conduct = .yes) :=
  outcomes check_72594047bd5b_35 e
example : tests check_72594047bd5b_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第十九条（节选）　公共污水管网未覆盖的宾馆、餐饮、洗车、旅游风景点、乡村旅游点、康养中心、独立工矿区等排放水污染物的企业事业单位和其他生产经营者应当自建配套的水污染物处理设施或者采取其他收集处理水污染物的措施，确保其排放的污水符合污染物排放标准。
应为事项正反记录核对
-/
def check_958467b713fd_19 : Rule :=
  ⟨"公共污水管网未覆盖的宾馆、餐饮、洗车、旅游风景点、乡村旅游点、康养中心、独立工矿区等排放水污染物的企业事业单位和其他生产经营者", .duty, "自建配套的水污染物处理设施或者采取其他收集处理水污染物的措施，确保其排放的污水符合污染物排放标准"⟩
theorem rule_958467b713fd_19 (e : Evidence) :
    (review check_958467b713fd_19 e = present check_958467b713fd_19.mode ↔ eligible check_958467b713fd_19 e ∧
      e.confirms check_958467b713fd_19.conduct = .yes ∧ e.refutes check_958467b713fd_19.conduct = .no) ∧
    (review check_958467b713fd_19 e = absent check_958467b713fd_19.mode ↔ eligible check_958467b713fd_19 e ∧
      e.confirms check_958467b713fd_19.conduct = .no ∧ e.refutes check_958467b713fd_19.conduct = .yes) ∧
    (review check_958467b713fd_19 e = .conflict ↔ eligible check_958467b713fd_19 e ∧
      e.confirms check_958467b713fd_19.conduct = .yes ∧ e.refutes check_958467b713fd_19.conduct = .yes) :=
  outcomes check_958467b713fd_19 e
example : tests check_958467b713fd_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第二十六条（节选）　生态环境、发展和改革、住房和城乡建设、水行政等主管部门应当建立健全排污口信息共享机制。
应为事项正反记录核对
-/
def check_958467b713fd_26 : Rule :=
  ⟨"生态环境、发展和改革、住房和城乡建设、水行政等主管部门", .duty, "建立健全排污口信息共享机制"⟩
theorem rule_958467b713fd_26 (e : Evidence) :
    (review check_958467b713fd_26 e = present check_958467b713fd_26.mode ↔ eligible check_958467b713fd_26 e ∧
      e.confirms check_958467b713fd_26.conduct = .yes ∧ e.refutes check_958467b713fd_26.conduct = .no) ∧
    (review check_958467b713fd_26 e = absent check_958467b713fd_26.mode ↔ eligible check_958467b713fd_26 e ∧
      e.confirms check_958467b713fd_26.conduct = .no ∧ e.refutes check_958467b713fd_26.conduct = .yes) ∧
    (review check_958467b713fd_26 e = .conflict ↔ eligible check_958467b713fd_26 e ∧
      e.confirms check_958467b713fd_26.conduct = .yes ∧ e.refutes check_958467b713fd_26.conduct = .yes) :=
  outcomes check_958467b713fd_26 e
example : tests check_958467b713fd_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第三十六条（节选）　在非汛期排放库底水体的，水电站运营单位、水库管理单位应当在七日前向所在地生态环境和水行政主管部门报告。
应为事项正反记录核对
-/
def check_958467b713fd_36 : Rule :=
  ⟨"在非汛期排放库底水体的，水电站运营单位、水库管理单位", .duty, "在七日前向所在地生态环境和水行政主管部门报告"⟩
theorem rule_958467b713fd_36 (e : Evidence) :
    (review check_958467b713fd_36 e = present check_958467b713fd_36.mode ↔ eligible check_958467b713fd_36 e ∧
      e.confirms check_958467b713fd_36.conduct = .yes ∧ e.refutes check_958467b713fd_36.conduct = .no) ∧
    (review check_958467b713fd_36 e = absent check_958467b713fd_36.mode ↔ eligible check_958467b713fd_36 e ∧
      e.confirms check_958467b713fd_36.conduct = .no ∧ e.refutes check_958467b713fd_36.conduct = .yes) ∧
    (review check_958467b713fd_36 e = .conflict ↔ eligible check_958467b713fd_36 e ∧
      e.confirms check_958467b713fd_36.conduct = .yes ∧ e.refutes check_958467b713fd_36.conduct = .yes) :=
  outcomes check_958467b713fd_36 e
example : tests check_958467b713fd_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
