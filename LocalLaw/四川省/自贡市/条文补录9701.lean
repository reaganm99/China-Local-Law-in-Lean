import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第二十八条（节选）　进行必要的基础设施、公共服务设施以及按照国土空间详细规划和保护规划进行风貌恢复建设的，应当将保护与改善民生相结合，鼓励聘用传统工匠，采用传统工艺和传统材料，保护传统格局、街巷肌理和历史风貌。
应为事项正反记录核对
-/
def check_336cf44b95eb_28 : Rule :=
  ⟨"进行必要的基础设施、公共服务设施以及按照国土空间详细规划和保护规划进行风貌恢复建设的，", .duty, "将保护与改善民生相结合，鼓励聘用传统工匠，采用传统工艺和传统材料，保护传统格局、街巷肌理和历史风貌"⟩
theorem rule_336cf44b95eb_28 (e : Evidence) :
    (review check_336cf44b95eb_28 e = present check_336cf44b95eb_28.mode ↔ eligible check_336cf44b95eb_28 e ∧
      e.confirms check_336cf44b95eb_28.conduct = .yes ∧ e.refutes check_336cf44b95eb_28.conduct = .no) ∧
    (review check_336cf44b95eb_28 e = absent check_336cf44b95eb_28.mode ↔ eligible check_336cf44b95eb_28 e ∧
      e.confirms check_336cf44b95eb_28.conduct = .no ∧ e.refutes check_336cf44b95eb_28.conduct = .yes) ∧
    (review check_336cf44b95eb_28 e = .conflict ↔ eligible check_336cf44b95eb_28 e ∧
      e.confirms check_336cf44b95eb_28.conduct = .yes ∧ e.refutes check_336cf44b95eb_28.conduct = .yes) :=
  outcomes check_336cf44b95eb_28 e
example : tests check_336cf44b95eb_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《自贡市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1538db04f39db
原文节选
第十六条（节选）　区人民政府应当按照管辖权限依法确定责任单位，明确其山体管理责任，并向社会公布责任单位名录。
应为事项正反记录核对
-/
def check_4fb45ad8b517_16 : Rule :=
  ⟨"区人民政府", .duty, "按照管辖权限依法确定责任单位，明确其山体管理责任，并向社会公布责任单位名录"⟩
theorem rule_4fb45ad8b517_16 (e : Evidence) :
    (review check_4fb45ad8b517_16 e = present check_4fb45ad8b517_16.mode ↔ eligible check_4fb45ad8b517_16 e ∧
      e.confirms check_4fb45ad8b517_16.conduct = .yes ∧ e.refutes check_4fb45ad8b517_16.conduct = .no) ∧
    (review check_4fb45ad8b517_16 e = absent check_4fb45ad8b517_16.mode ↔ eligible check_4fb45ad8b517_16 e ∧
      e.confirms check_4fb45ad8b517_16.conduct = .no ∧ e.refutes check_4fb45ad8b517_16.conduct = .yes) ∧
    (review check_4fb45ad8b517_16 e = .conflict ↔ eligible check_4fb45ad8b517_16 e ∧
      e.confirms check_4fb45ad8b517_16.conduct = .yes ∧ e.refutes check_4fb45ad8b517_16.conduct = .yes) :=
  outcomes check_4fb45ad8b517_16 e
example : tests check_4fb45ad8b517_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第六条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_ae10cae5e257_6 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_ae10cae5e257_6 (e : Evidence) :
    (review check_ae10cae5e257_6 e = present check_ae10cae5e257_6.mode ↔ eligible check_ae10cae5e257_6 e ∧
      e.confirms check_ae10cae5e257_6.conduct = .yes ∧ e.refutes check_ae10cae5e257_6.conduct = .no) ∧
    (review check_ae10cae5e257_6 e = absent check_ae10cae5e257_6.mode ↔ eligible check_ae10cae5e257_6 e ∧
      e.confirms check_ae10cae5e257_6.conduct = .no ∧ e.refutes check_ae10cae5e257_6.conduct = .yes) ∧
    (review check_ae10cae5e257_6 e = .conflict ↔ eligible check_ae10cae5e257_6 e ∧
      e.confirms check_ae10cae5e257_6.conduct = .yes ∧ e.refutes check_ae10cae5e257_6.conduct = .yes) :=
  outcomes check_ae10cae5e257_6 e
example : tests check_ae10cae5e257_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《自贡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15334d5b130d7
原文节选
第十九条（节选）　同一部门对同一检查对象实施多项检查的，应当合并一次进行。
应为事项正反记录核对
-/
def check_998a481e4706_19 : Rule :=
  ⟨"同一部门对同一检查对象实施多项检查的，", .duty, "合并一次进行"⟩
theorem rule_998a481e4706_19 (e : Evidence) :
    (review check_998a481e4706_19 e = present check_998a481e4706_19.mode ↔ eligible check_998a481e4706_19 e ∧
      e.confirms check_998a481e4706_19.conduct = .yes ∧ e.refutes check_998a481e4706_19.conduct = .no) ∧
    (review check_998a481e4706_19 e = absent check_998a481e4706_19.mode ↔ eligible check_998a481e4706_19 e ∧
      e.confirms check_998a481e4706_19.conduct = .no ∧ e.refutes check_998a481e4706_19.conduct = .yes) ∧
    (review check_998a481e4706_19 e = .conflict ↔ eligible check_998a481e4706_19 e ∧
      e.confirms check_998a481e4706_19.conduct = .yes ∧ e.refutes check_998a481e4706_19.conduct = .yes) :=
  outcomes check_998a481e4706_19 e
example : tests check_998a481e4706_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
