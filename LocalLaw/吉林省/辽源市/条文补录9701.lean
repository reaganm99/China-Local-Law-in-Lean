import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第十二条（节选）　在已建成和规划建设的热电联产集中供热范围内，不得新建、扩建除调峰锅炉以外的永久性燃煤锅炉。
禁止事项正反记录核对
-/
def check_8899824e13c3_12 : Rule :=
  ⟨"在已建成和规划建设的热电联产集中供热范围内，", .ban, "新建、扩建除调峰锅炉以外的永久性燃煤锅炉"⟩
theorem rule_8899824e13c3_12 (e : Evidence) :
    (review check_8899824e13c3_12 e = present check_8899824e13c3_12.mode ↔ eligible check_8899824e13c3_12 e ∧
      e.confirms check_8899824e13c3_12.conduct = .yes ∧ e.refutes check_8899824e13c3_12.conduct = .no) ∧
    (review check_8899824e13c3_12 e = absent check_8899824e13c3_12.mode ↔ eligible check_8899824e13c3_12 e ∧
      e.confirms check_8899824e13c3_12.conduct = .no ∧ e.refutes check_8899824e13c3_12.conduct = .yes) ∧
    (review check_8899824e13c3_12 e = .conflict ↔ eligible check_8899824e13c3_12 e ∧
      e.confirms check_8899824e13c3_12.conduct = .yes ∧ e.refutes check_8899824e13c3_12.conduct = .yes) :=
  outcomes check_8899824e13c3_12 e
example : tests check_8899824e13c3_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第三十三条（节选）　供热经营企业应当科学、合理调配流量和热量输出。
应为事项正反记录核对
-/
def check_8899824e13c3_33 : Rule :=
  ⟨"供热经营企业", .duty, "科学、合理调配流量和热量输出"⟩
theorem rule_8899824e13c3_33 (e : Evidence) :
    (review check_8899824e13c3_33 e = present check_8899824e13c3_33.mode ↔ eligible check_8899824e13c3_33 e ∧
      e.confirms check_8899824e13c3_33.conduct = .yes ∧ e.refutes check_8899824e13c3_33.conduct = .no) ∧
    (review check_8899824e13c3_33 e = absent check_8899824e13c3_33.mode ↔ eligible check_8899824e13c3_33 e ∧
      e.confirms check_8899824e13c3_33.conduct = .no ∧ e.refutes check_8899824e13c3_33.conduct = .yes) ∧
    (review check_8899824e13c3_33 e = .conflict ↔ eligible check_8899824e13c3_33 e ∧
      e.confirms check_8899824e13c3_33.conduct = .yes ∧ e.refutes check_8899824e13c3_33.conduct = .yes) :=
  outcomes check_8899824e13c3_33 e
example : tests check_8899824e13c3_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽源市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6907ce1d7f
原文节选
第二十条（节选）　建筑外立面管理责任人应当对建筑外立面开展日常检查，并按照城市容貌标准等相关要求进行清洗、粉饰、修缮、修复等维护。
应为事项正反记录核对
-/
def check_6e7b49deac7d_20 : Rule :=
  ⟨"建筑外立面管理责任人", .duty, "对建筑外立面开展日常检查，并按照城市容貌标准等相关要求进行清洗、粉饰、修缮、修复等维护"⟩
theorem rule_6e7b49deac7d_20 (e : Evidence) :
    (review check_6e7b49deac7d_20 e = present check_6e7b49deac7d_20.mode ↔ eligible check_6e7b49deac7d_20 e ∧
      e.confirms check_6e7b49deac7d_20.conduct = .yes ∧ e.refutes check_6e7b49deac7d_20.conduct = .no) ∧
    (review check_6e7b49deac7d_20 e = absent check_6e7b49deac7d_20.mode ↔ eligible check_6e7b49deac7d_20 e ∧
      e.confirms check_6e7b49deac7d_20.conduct = .no ∧ e.refutes check_6e7b49deac7d_20.conduct = .yes) ∧
    (review check_6e7b49deac7d_20 e = .conflict ↔ eligible check_6e7b49deac7d_20 e ∧
      e.confirms check_6e7b49deac7d_20.conduct = .yes ∧ e.refutes check_6e7b49deac7d_20.conduct = .yes) :=
  outcomes check_6e7b49deac7d_20 e
example : tests check_6e7b49deac7d_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文节选
第十六条（节选）　城市公共绿地和居住区绿地建设应当以植物造景为主，选用适合当地自然条件的树木花草。
应为事项正反记录核对
-/
def check_d5bbabc1c327_16 : Rule :=
  ⟨"城市公共绿地和居住区绿地建设", .duty, "以植物造景为主，选用适合当地自然条件的树木花草"⟩
theorem rule_d5bbabc1c327_16 (e : Evidence) :
    (review check_d5bbabc1c327_16 e = present check_d5bbabc1c327_16.mode ↔ eligible check_d5bbabc1c327_16 e ∧
      e.confirms check_d5bbabc1c327_16.conduct = .yes ∧ e.refutes check_d5bbabc1c327_16.conduct = .no) ∧
    (review check_d5bbabc1c327_16 e = absent check_d5bbabc1c327_16.mode ↔ eligible check_d5bbabc1c327_16 e ∧
      e.confirms check_d5bbabc1c327_16.conduct = .no ∧ e.refutes check_d5bbabc1c327_16.conduct = .yes) ∧
    (review check_d5bbabc1c327_16 e = .conflict ↔ eligible check_d5bbabc1c327_16 e ∧
      e.confirms check_d5bbabc1c327_16.conduct = .yes ∧ e.refutes check_d5bbabc1c327_16.conduct = .yes) :=
  outcomes check_d5bbabc1c327_16 e
example : tests check_d5bbabc1c327_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文节选
第二十一条（节选）　对保护区内擅自开荒耕种的国有土地，市、县人民政府应当依法收回。
应为事项正反记录核对
-/
def check_84ac870ae1df_21 : Rule :=
  ⟨"对保护区内擅自开荒耕种的国有土地，市、县人民政府", .duty, "依法收回"⟩
theorem rule_84ac870ae1df_21 (e : Evidence) :
    (review check_84ac870ae1df_21 e = present check_84ac870ae1df_21.mode ↔ eligible check_84ac870ae1df_21 e ∧
      e.confirms check_84ac870ae1df_21.conduct = .yes ∧ e.refutes check_84ac870ae1df_21.conduct = .no) ∧
    (review check_84ac870ae1df_21 e = absent check_84ac870ae1df_21.mode ↔ eligible check_84ac870ae1df_21 e ∧
      e.confirms check_84ac870ae1df_21.conduct = .no ∧ e.refutes check_84ac870ae1df_21.conduct = .yes) ∧
    (review check_84ac870ae1df_21 e = .conflict ↔ eligible check_84ac870ae1df_21 e ∧
      e.confirms check_84ac870ae1df_21.conduct = .yes ∧ e.refutes check_84ac870ae1df_21.conduct = .yes) :=
  outcomes check_84ac870ae1df_21 e
example : tests check_84ac870ae1df_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文节选
第六条（节选）　社会组织和个人对煤矿文化遗产保护事业的捐赠，专项用于煤矿文化遗产保护事业，任何组织和个人不得侵占、挪用。
禁止事项正反记录核对
-/
def check_734a06b70d45_6 : Rule :=
  ⟨"社会组织和个人对煤矿文化遗产保护事业的捐赠，专项用于煤矿文化遗产保护事业，任何组织和个人", .ban, "侵占、挪用"⟩
theorem rule_734a06b70d45_6 (e : Evidence) :
    (review check_734a06b70d45_6 e = present check_734a06b70d45_6.mode ↔ eligible check_734a06b70d45_6 e ∧
      e.confirms check_734a06b70d45_6.conduct = .yes ∧ e.refutes check_734a06b70d45_6.conduct = .no) ∧
    (review check_734a06b70d45_6 e = absent check_734a06b70d45_6.mode ↔ eligible check_734a06b70d45_6 e ∧
      e.confirms check_734a06b70d45_6.conduct = .no ∧ e.refutes check_734a06b70d45_6.conduct = .yes) ∧
    (review check_734a06b70d45_6 e = .conflict ↔ eligible check_734a06b70d45_6 e ∧
      e.confirms check_734a06b70d45_6.conduct = .yes ∧ e.refutes check_734a06b70d45_6.conduct = .yes) :=
  outcomes check_734a06b70d45_6 e
example : tests check_734a06b70d45_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽源市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a1bcdc1059d
原文节选
第三条（节选）　辽河流域水环境协同保护应当坚持上下游统筹、左右岸联动和干支流互补，水资源保护、水污染治理和水生态修复共治，政策协同、工作协同和市内协同、省内协同并举，水域保护与岸线保护共同推进，构建全面、系统、协同、高效工作格局。
应为事项正反记录核对
-/
def check_a357b84ef0d0_3 : Rule :=
  ⟨"辽河流域水环境协同保护", .duty, "坚持上下游统筹、左右岸联动和干支流互补，水资源保护、水污染治理和水生态修复共治，政策协同、工作协同和市内协同、省内协同并举，水域保护与岸线保护共同推进，构建全面、系统、协同、高效工作格局"⟩
theorem rule_a357b84ef0d0_3 (e : Evidence) :
    (review check_a357b84ef0d0_3 e = present check_a357b84ef0d0_3.mode ↔ eligible check_a357b84ef0d0_3 e ∧
      e.confirms check_a357b84ef0d0_3.conduct = .yes ∧ e.refutes check_a357b84ef0d0_3.conduct = .no) ∧
    (review check_a357b84ef0d0_3 e = absent check_a357b84ef0d0_3.mode ↔ eligible check_a357b84ef0d0_3 e ∧
      e.confirms check_a357b84ef0d0_3.conduct = .no ∧ e.refutes check_a357b84ef0d0_3.conduct = .yes) ∧
    (review check_a357b84ef0d0_3 e = .conflict ↔ eligible check_a357b84ef0d0_3 e ∧
      e.confirms check_a357b84ef0d0_3.conduct = .yes ∧ e.refutes check_a357b84ef0d0_3.conduct = .yes) :=
  outcomes check_a357b84ef0d0_3 e
example : tests check_a357b84ef0d0_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
