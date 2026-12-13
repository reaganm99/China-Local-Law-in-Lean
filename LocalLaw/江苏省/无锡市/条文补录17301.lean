import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第三十九条（节选）　本条例所称学校，是指国家举办的实施义务教育的学校。
地方用语在完整释义下的个案归类
-/
def check_823bd5d3c5d8_39 : Rule :=
  ⟨"学校", "国家举办的实施义务教育的学校"⟩
theorem rule_823bd5d3c5d8_39 (e : Review) :
    assess check_823bd5d3c5d8_39 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_823bd5d3c5d8_39.term = .yes ∧
      ((e.description check_823bd5d3c5d8_39.meaning = .yes ∧ e.usage check_823bd5d3c5d8_39.term = .no) ∨
       (e.description check_823bd5d3c5d8_39.meaning = .no ∧ e.usage check_823bd5d3c5d8_39.term = .yes)) :=
  conflict_iff check_823bd5d3c5d8_39 e
example : tests check_823bd5d3c5d8_39 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文节选
第三条（节选）　本条例所称工资协议，是指职工方代表与企业方代表在协商一致基础上签订的有关职工工资等事项的专项集体合同。
地方用语在完整释义下的个案归类
-/
def check_6678eb062d16_3 : Rule :=
  ⟨"工资协议", "职工方代表与企业方代表在协商一致基础上签订的有关职工工资等事项的专项集体合同"⟩
theorem rule_6678eb062d16_3 (e : Review) :
    assess check_6678eb062d16_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6678eb062d16_3.term = .yes ∧
      ((e.description check_6678eb062d16_3.meaning = .yes ∧ e.usage check_6678eb062d16_3.term = .no) ∨
       (e.description check_6678eb062d16_3.meaning = .no ∧ e.usage check_6678eb062d16_3.term = .yes)) :=
  conflict_iff check_6678eb062d16_3 e
example : tests check_6678eb062d16_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《无锡市各级人民代表大会常务委员会监督司法工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288825623f6e
原文节选
第二条（节选）　本条例所称司法工作是指本市各级人民法院、人民检察院和人民政府的公安机关、国家安全机关、司法行政机关（以下统称司法机关）的执法活动及其相关工作。
地方用语在完整释义下的个案归类
-/
def check_1a3fe46da0c2_2 : Rule :=
  ⟨"司法工作", "本市各级人民法院、人民检察院和人民政府的公安机关、国家安全机关、司法行政机关（以下统称司法机关）的执法活动及其相关工作"⟩
theorem rule_1a3fe46da0c2_2 (e : Review) :
    assess check_1a3fe46da0c2_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1a3fe46da0c2_2.term = .yes ∧
      ((e.description check_1a3fe46da0c2_2.meaning = .yes ∧ e.usage check_1a3fe46da0c2_2.term = .no) ∨
       (e.description check_1a3fe46da0c2_2.meaning = .no ∧ e.usage check_1a3fe46da0c2_2.term = .yes)) :=
  conflict_iff check_1a3fe46da0c2_2 e
example : tests check_1a3fe46da0c2_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《无锡市外送快餐卫生管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884de373cdf
原文节选
第二条（节选）　本规定所称的外送快餐又称集体用餐配送膳食，是指集体用餐配送单位集中加工、分装、配送的菜肴和主食，包括盒装和桶装配送膳食。
地方用语在完整释义下的个案归类
-/
def check_4d530027a2df_2 : Rule :=
  ⟨"外送快餐又称集体用餐配送膳食", "集体用餐配送单位集中加工、分装、配送的菜肴和主食，包括盒装和桶装配送膳食"⟩
theorem rule_4d530027a2df_2 (e : Review) :
    assess check_4d530027a2df_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4d530027a2df_2.term = .yes ∧
      ((e.description check_4d530027a2df_2.meaning = .yes ∧ e.usage check_4d530027a2df_2.term = .no) ∨
       (e.description check_4d530027a2df_2.meaning = .no ∧ e.usage check_4d530027a2df_2.term = .yes)) :=
  conflict_iff check_4d530027a2df_2 e
example : tests check_4d530027a2df_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《无锡市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c68ce80758
原文节选
第三条（节选）　本条例所称的职务犯罪，是指国家工作人员的贪污贿赂犯罪，国家机关工作人员的渎职犯罪、利用职权实施的侵犯公民人身权利和民主权利的犯罪，以及国家机关工作人员利用职权实施的其他重大犯罪。
地方用语在完整释义下的个案归类
-/
def check_5aa3f0165e47_3 : Rule :=
  ⟨"职务犯罪", "国家工作人员的贪污贿赂犯罪，国家机关工作人员的渎职犯罪、利用职权实施的侵犯公民人身权利和民主权利的犯罪，以及国家机关工作人员利用职权实施的其他重大犯罪"⟩
theorem rule_5aa3f0165e47_3 (e : Review) :
    assess check_5aa3f0165e47_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5aa3f0165e47_3.term = .yes ∧
      ((e.description check_5aa3f0165e47_3.meaning = .yes ∧ e.usage check_5aa3f0165e47_3.term = .no) ∨
       (e.description check_5aa3f0165e47_3.meaning = .no ∧ e.usage check_5aa3f0165e47_3.term = .yes)) :=
  conflict_iff check_5aa3f0165e47_3 e
example : tests check_5aa3f0165e47_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
