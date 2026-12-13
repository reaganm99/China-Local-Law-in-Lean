import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第七条（节选）　立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_ce90999cf0a1_7 : Rule :=
  ⟨"立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_ce90999cf0a1_7 (e : Evidence) :
    (review check_ce90999cf0a1_7 e = present check_ce90999cf0a1_7.mode ↔ eligible check_ce90999cf0a1_7 e ∧
      e.confirms check_ce90999cf0a1_7.conduct = .yes ∧ e.refutes check_ce90999cf0a1_7.conduct = .no) ∧
    (review check_ce90999cf0a1_7 e = absent check_ce90999cf0a1_7.mode ↔ eligible check_ce90999cf0a1_7 e ∧
      e.confirms check_ce90999cf0a1_7.conduct = .no ∧ e.refutes check_ce90999cf0a1_7.conduct = .yes) ∧
    (review check_ce90999cf0a1_7 e = .conflict ↔ eligible check_ce90999cf0a1_7 e ∧
      e.confirms check_ce90999cf0a1_7.conduct = .yes ∧ e.refutes check_ce90999cf0a1_7.conduct = .yes) :=
  outcomes check_ce90999cf0a1_7 e
example : tests check_ce90999cf0a1_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南藏族自治州促进清洁能源产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323
原文节选
第三十一条（节选）　自治州、县人民政府及其科技、教育、人力资源和社会保障等部门应当建立与专业咨询机构和科研院所、高等院校等的合作机制，发挥科技援青、东西部协作、对口支援等机制作用，加强清洁能源领域的人才培养和引进，为清洁能源产业发展提供智力支撑。
应为事项正反记录核对
-/
def check_aa407425dced_31 : Rule :=
  ⟨"自治州、县人民政府及其科技、教育、人力资源和社会保障等部门", .duty, "建立与专业咨询机构和科研院所、高等院校等的合作机制，发挥科技援青、东西部协作、对口支援等机制作用，加强清洁能源领域的人才培养和引进，为清洁能源产业发展提供智力支撑"⟩
theorem rule_aa407425dced_31 (e : Evidence) :
    (review check_aa407425dced_31 e = present check_aa407425dced_31.mode ↔ eligible check_aa407425dced_31 e ∧
      e.confirms check_aa407425dced_31.conduct = .yes ∧ e.refutes check_aa407425dced_31.conduct = .no) ∧
    (review check_aa407425dced_31 e = absent check_aa407425dced_31.mode ↔ eligible check_aa407425dced_31 e ∧
      e.confirms check_aa407425dced_31.conduct = .no ∧ e.refutes check_aa407425dced_31.conduct = .yes) ∧
    (review check_aa407425dced_31 e = .conflict ↔ eligible check_aa407425dced_31 e ∧
      e.confirms check_aa407425dced_31.conduct = .yes ∧ e.refutes check_aa407425dced_31.conduct = .yes) :=
  outcomes check_aa407425dced_31 e
example : tests check_aa407425dced_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南藏族自治州城镇集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
原文节选
第二十五条（节选）　自治州、县人民政府应当对享受城镇最低生活保障待遇的居民和其他特殊困难群体，给予采暖补助或者补贴。
应为事项正反记录核对
-/
def check_9c863a61df97_25 : Rule :=
  ⟨"自治州、县人民政府", .duty, "对享受城镇最低生活保障待遇的居民和其他特殊困难群体，给予采暖补助或者补贴"⟩
theorem rule_9c863a61df97_25 (e : Evidence) :
    (review check_9c863a61df97_25 e = present check_9c863a61df97_25.mode ↔ eligible check_9c863a61df97_25 e ∧
      e.confirms check_9c863a61df97_25.conduct = .yes ∧ e.refutes check_9c863a61df97_25.conduct = .no) ∧
    (review check_9c863a61df97_25 e = absent check_9c863a61df97_25.mode ↔ eligible check_9c863a61df97_25 e ∧
      e.confirms check_9c863a61df97_25.conduct = .no ∧ e.refutes check_9c863a61df97_25.conduct = .yes) ∧
    (review check_9c863a61df97_25 e = .conflict ↔ eligible check_9c863a61df97_25 e ∧
      e.confirms check_9c863a61df97_25.conduct = .yes ∧ e.refutes check_9c863a61df97_25.conduct = .yes) :=
  outcomes check_9c863a61df97_25 e
example : tests check_9c863a61df97_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
