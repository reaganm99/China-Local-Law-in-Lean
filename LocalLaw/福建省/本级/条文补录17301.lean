import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《福建省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046c47c8b2887
原文节选
第二条（节选）　本条例所称农业生态环境，是指农业生物赖以生存和繁衍的各种天然和人工改造的环境要素的总和，包括土壤、水体、大气、生物等。
地方用语在完整释义下的个案归类
-/
def check_c793095b1b84_2 : Rule :=
  ⟨"农业生态环境", "农业生物赖以生存和繁衍的各种天然和人工改造的环境要素的总和，包括土壤、水体、大气、生物等"⟩
theorem rule_c793095b1b84_2 (e : Review) :
    assess check_c793095b1b84_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c793095b1b84_2.term = .yes ∧
      ((e.description check_c793095b1b84_2.meaning = .yes ∧ e.usage check_c793095b1b84_2.term = .no) ∨
       (e.description check_c793095b1b84_2.meaning = .no ∧ e.usage check_c793095b1b84_2.term = .yes)) :=
  conflict_iff check_c793095b1b84_2 e
example : tests check_c793095b1b84_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第三条（节选）　本条例所称见义勇为，是指公民在法定职责、法定义务之外，为保护国家、集体利益和他人的人身、财产安全，挺身而出，与正在发生的违法犯罪行为作斗争或者抢险、救灾、救人的合法行为。
地方用语在完整释义下的个案归类
-/
def check_0f8ef197873c_3 : Rule :=
  ⟨"见义勇为", "公民在法定职责、法定义务之外，为保护国家、集体利益和他人的人身、财产安全，挺身而出，与正在发生的违法犯罪行为作斗争或者抢险、救灾、救人的合法行为"⟩
theorem rule_0f8ef197873c_3 (e : Review) :
    assess check_0f8ef197873c_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0f8ef197873c_3.term = .yes ∧
      ((e.description check_0f8ef197873c_3.meaning = .yes ∧ e.usage check_0f8ef197873c_3.term = .no) ∨
       (e.description check_0f8ef197873c_3.meaning = .no ∧ e.usage check_0f8ef197873c_3.term = .yes)) :=
  conflict_iff check_0f8ef197873c_3 e
example : tests check_0f8ef197873c_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第二条（节选）　本办法所称的特种行业是指旅馆业、印章刻制业、印刷业、旧货交易业、废旧金属收购业、典当业、拍卖业、报废机动车回收业和机动车维修业。
地方用语在完整释义下的个案归类
-/
def check_c4cdc9040c4a_2 : Rule :=
  ⟨"特种行业", "旅馆业、印章刻制业、印刷业、旧货交易业、废旧金属收购业、典当业、拍卖业、报废机动车回收业和机动车维修业"⟩
theorem rule_c4cdc9040c4a_2 (e : Review) :
    assess check_c4cdc9040c4a_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c4cdc9040c4a_2.term = .yes ∧
      ((e.description check_c4cdc9040c4a_2.meaning = .yes ∧ e.usage check_c4cdc9040c4a_2.term = .no) ∨
       (e.description check_c4cdc9040c4a_2.meaning = .no ∧ e.usage check_c4cdc9040c4a_2.term = .yes)) :=
  conflict_iff check_c4cdc9040c4a_2 e
example : tests check_c4cdc9040c4a_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文节选
第三条（节选）　本条例所称电信设施，是指组成公用电信网的所有设施，包括通信光(电)缆、通信管道、通信杆塔、通信分线箱(盒)、通信交接箱(间)、公用电话亭、通信基站、通信机房、供电设备、配套场地和安全设施等用于实现电信功能的通信交换设备、通信传输设备、通信配套设备和设施。
地方用语在完整释义下的个案归类
-/
def check_fdf5f53d1ffe_3 : Rule :=
  ⟨"电信设施", "组成公用电信网的所有设施，包括通信光(电)缆、通信管道、通信杆塔、通信分线箱(盒)、通信交接箱(间)、公用电话亭、通信基站、通信机房、供电设备、配套场地和安全设施等用于实现电信功能的通信交换设备、通信传输设备、通信配套设备和设施"⟩
theorem rule_fdf5f53d1ffe_3 (e : Review) :
    assess check_fdf5f53d1ffe_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_fdf5f53d1ffe_3.term = .yes ∧
      ((e.description check_fdf5f53d1ffe_3.meaning = .yes ∧ e.usage check_fdf5f53d1ffe_3.term = .no) ∨
       (e.description check_fdf5f53d1ffe_3.meaning = .no ∧ e.usage check_fdf5f53d1ffe_3.term = .yes)) :=
  conflict_iff check_fdf5f53d1ffe_3 e
example : tests check_fdf5f53d1ffe_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
