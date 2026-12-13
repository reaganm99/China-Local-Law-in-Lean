import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b662f4a774bda
原文节选
第二十二条（节选）　自治区人民代表大会专门委员会应当自代表建议交办之日起，按照职责对自治区人民政府、监察委员会、高级人民法院、人民检察院和有关机关、组织承办的代表建议办理、答复及落实情况进行督促检查，并向自治区人民代表大会常务委员会主任会议报告督促检查情况。
应为事项正反记录核对
-/
def check_2f7eb99c2b52_22 : Rule :=
  ⟨"自治区人民代表大会专门委员会", .duty, "自代表建议交办之日起，按照职责对自治区人民政府、监察委员会、高级人民法院、人民检察院和有关机关、组织承办的代表建议办理、答复及落实情况进行督促检查，并向自治区人民代表大会常务委员会主任会议报告督促检查情况"⟩
theorem rule_2f7eb99c2b52_22 (e : Evidence) :
    (review check_2f7eb99c2b52_22 e = present check_2f7eb99c2b52_22.mode ↔ eligible check_2f7eb99c2b52_22 e ∧
      e.confirms check_2f7eb99c2b52_22.conduct = .yes ∧ e.refutes check_2f7eb99c2b52_22.conduct = .no) ∧
    (review check_2f7eb99c2b52_22 e = absent check_2f7eb99c2b52_22.mode ↔ eligible check_2f7eb99c2b52_22 e ∧
      e.confirms check_2f7eb99c2b52_22.conduct = .no ∧ e.refutes check_2f7eb99c2b52_22.conduct = .yes) ∧
    (review check_2f7eb99c2b52_22 e = .conflict ↔ eligible check_2f7eb99c2b52_22 e ∧
      e.confirms check_2f7eb99c2b52_22.conduct = .yes ∧ e.refutes check_2f7eb99c2b52_22.conduct = .yes) :=
  outcomes check_2f7eb99c2b52_22 e
example : tests check_2f7eb99c2b52_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第十四条（节选）　主任会议认为必要时，可以由提请机关或者提请人向常委会会议介绍拟任免人员、拟撤销职务人员的情况。
可选事项正反记录核对
-/
def check_0a61a79d654c_14 : Rule :=
  ⟨"主任会议认为必要时，", .choice, "由提请机关或者提请人向常委会会议介绍拟任免人员、拟撤销职务人员的情况"⟩
theorem rule_0a61a79d654c_14 (e : Evidence) :
    (review check_0a61a79d654c_14 e = present check_0a61a79d654c_14.mode ↔ eligible check_0a61a79d654c_14 e ∧
      e.confirms check_0a61a79d654c_14.conduct = .yes ∧ e.refutes check_0a61a79d654c_14.conduct = .no) ∧
    (review check_0a61a79d654c_14 e = absent check_0a61a79d654c_14.mode ↔ eligible check_0a61a79d654c_14 e ∧
      e.confirms check_0a61a79d654c_14.conduct = .no ∧ e.refutes check_0a61a79d654c_14.conduct = .yes) ∧
    (review check_0a61a79d654c_14 e = .conflict ↔ eligible check_0a61a79d654c_14 e ∧
      e.confirms check_0a61a79d654c_14.conduct = .yes ∧ e.refutes check_0a61a79d654c_14.conduct = .yes) :=
  outcomes check_0a61a79d654c_14 e
example : tests check_0a61a79d654c_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第四十条（节选）　司法鉴定机构应当自司法鉴定委托书生效之日起三十个工作日内完成鉴定。
应为事项正反记录核对
-/
def check_4a59f2d6ac94_40 : Rule :=
  ⟨"司法鉴定机构", .duty, "自司法鉴定委托书生效之日起三十个工作日内完成鉴定"⟩
theorem rule_4a59f2d6ac94_40 (e : Evidence) :
    (review check_4a59f2d6ac94_40 e = present check_4a59f2d6ac94_40.mode ↔ eligible check_4a59f2d6ac94_40 e ∧
      e.confirms check_4a59f2d6ac94_40.conduct = .yes ∧ e.refutes check_4a59f2d6ac94_40.conduct = .no) ∧
    (review check_4a59f2d6ac94_40 e = absent check_4a59f2d6ac94_40.mode ↔ eligible check_4a59f2d6ac94_40 e ∧
      e.confirms check_4a59f2d6ac94_40.conduct = .no ∧ e.refutes check_4a59f2d6ac94_40.conduct = .yes) ∧
    (review check_4a59f2d6ac94_40 e = .conflict ↔ eligible check_4a59f2d6ac94_40 e ∧
      e.confirms check_4a59f2d6ac94_40.conduct = .yes ∧ e.refutes check_4a59f2d6ac94_40.conduct = .yes) :=
  outcomes check_4a59f2d6ac94_40 e
example : tests check_4a59f2d6ac94_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c9cae4c6331
原文节选
第二十三条（节选）　在煤矿作业中，出现危及职工人身安全的紧急情况时，作业现场负责人、安全管理人员有权决定停止作业，立即撤离作业场所，并报告有关负责人。
权利行使正反记录核对
-/
def check_c204dc3959b8_23 : Rule :=
  ⟨"在煤矿作业中，出现危及职工人身安全的紧急情况时，作业现场负责人、安全管理人员", .right, "决定停止作业，立即撤离作业场所，并报告有关负责人"⟩
theorem rule_c204dc3959b8_23 (e : Evidence) :
    (review check_c204dc3959b8_23 e = present check_c204dc3959b8_23.mode ↔ eligible check_c204dc3959b8_23 e ∧
      e.confirms check_c204dc3959b8_23.conduct = .yes ∧ e.refutes check_c204dc3959b8_23.conduct = .no) ∧
    (review check_c204dc3959b8_23 e = absent check_c204dc3959b8_23.mode ↔ eligible check_c204dc3959b8_23 e ∧
      e.confirms check_c204dc3959b8_23.conduct = .no ∧ e.refutes check_c204dc3959b8_23.conduct = .yes) ∧
    (review check_c204dc3959b8_23 e = .conflict ↔ eligible check_c204dc3959b8_23 e ∧
      e.confirms check_c204dc3959b8_23.conduct = .yes ∧ e.refutes check_c204dc3959b8_23.conduct = .yes) :=
  outcomes check_c204dc3959b8_23 e
example : tests check_c204dc3959b8_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .rightExercised, .pending, .rightUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第二十八条（节选）　任何个人不得强行代写选票。
禁止事项正反记录核对
-/
def check_dbf913d3f972_28 : Rule :=
  ⟨"任何个人", .ban, "强行代写选票"⟩
theorem rule_dbf913d3f972_28 (e : Evidence) :
    (review check_dbf913d3f972_28 e = present check_dbf913d3f972_28.mode ↔ eligible check_dbf913d3f972_28 e ∧
      e.confirms check_dbf913d3f972_28.conduct = .yes ∧ e.refutes check_dbf913d3f972_28.conduct = .no) ∧
    (review check_dbf913d3f972_28 e = absent check_dbf913d3f972_28.mode ↔ eligible check_dbf913d3f972_28 e ∧
      e.confirms check_dbf913d3f972_28.conduct = .no ∧ e.refutes check_dbf913d3f972_28.conduct = .yes) ∧
    (review check_dbf913d3f972_28 e = .conflict ↔ eligible check_dbf913d3f972_28 e ∧
      e.confirms check_dbf913d3f972_28.conduct = .yes ∧ e.refutes check_dbf913d3f972_28.conduct = .yes) :=
  outcomes check_dbf913d3f972_28 e
example : tests check_dbf913d3f972_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第三十七条（节选）　上届村民委员会应当自新一届村民委员会产生之日起十日内移交印章、办公场所、办公用具、集体财务账目、固定资产、工作档案、债权债务及其他遗留问题等。
应为事项正反记录核对
-/
def check_dbf913d3f972_37 : Rule :=
  ⟨"上届村民委员会", .duty, "自新一届村民委员会产生之日起十日内移交印章、办公场所、办公用具、集体财务账目、固定资产、工作档案、债权债务及其他遗留问题等"⟩
theorem rule_dbf913d3f972_37 (e : Evidence) :
    (review check_dbf913d3f972_37 e = present check_dbf913d3f972_37.mode ↔ eligible check_dbf913d3f972_37 e ∧
      e.confirms check_dbf913d3f972_37.conduct = .yes ∧ e.refutes check_dbf913d3f972_37.conduct = .no) ∧
    (review check_dbf913d3f972_37 e = absent check_dbf913d3f972_37.mode ↔ eligible check_dbf913d3f972_37 e ∧
      e.confirms check_dbf913d3f972_37.conduct = .no ∧ e.refutes check_dbf913d3f972_37.conduct = .yes) ∧
    (review check_dbf913d3f972_37 e = .conflict ↔ eligible check_dbf913d3f972_37 e ∧
      e.confirms check_dbf913d3f972_37.conduct = .yes ∧ e.refutes check_dbf913d3f972_37.conduct = .yes) :=
  outcomes check_dbf913d3f972_37 e
example : tests check_dbf913d3f972_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第六十三条（节选）　业主出租房屋或者车库、车位的，应当在租赁合同中载明承租人在物业管理活动中的权利与义务，并将承租人、租赁期限、物业服务和水、电、燃气、热力等费用交纳的约定等情况，自租赁合同生效之日起七日内告知物业服务人。
应为事项正反记录核对
-/
def check_4ff48313a194_63 : Rule :=
  ⟨"业主出租房屋或者车库、车位的，", .duty, "在租赁合同中载明承租人在物业管理活动中的权利与义务，并将承租人、租赁期限、物业服务和水、电、燃气、热力等费用交纳的约定等情况，自租赁合同生效之日起七日内告知物业服务人"⟩
theorem rule_4ff48313a194_63 (e : Evidence) :
    (review check_4ff48313a194_63 e = present check_4ff48313a194_63.mode ↔ eligible check_4ff48313a194_63 e ∧
      e.confirms check_4ff48313a194_63.conduct = .yes ∧ e.refutes check_4ff48313a194_63.conduct = .no) ∧
    (review check_4ff48313a194_63 e = absent check_4ff48313a194_63.mode ↔ eligible check_4ff48313a194_63 e ∧
      e.confirms check_4ff48313a194_63.conduct = .no ∧ e.refutes check_4ff48313a194_63.conduct = .yes) ∧
    (review check_4ff48313a194_63 e = .conflict ↔ eligible check_4ff48313a194_63 e ∧
      e.confirms check_4ff48313a194_63.conduct = .yes ∧ e.refutes check_4ff48313a194_63.conduct = .yes) :=
  outcomes check_4ff48313a194_63 e
example : tests check_4ff48313a194_63 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第二十二条（节选）　职工有权监督和罢免本单位的职工代表，监督办法和罢免程序由企业事业单位、社会组织职工代表大会确定。
权利行使正反记录核对
-/
def check_f5bd4de48afe_22 : Rule :=
  ⟨"职工", .right, "监督和罢免本单位的职工代表，监督办法和罢免程序由企业事业单位、社会组织职工代表大会确定"⟩
theorem rule_f5bd4de48afe_22 (e : Evidence) :
    (review check_f5bd4de48afe_22 e = present check_f5bd4de48afe_22.mode ↔ eligible check_f5bd4de48afe_22 e ∧
      e.confirms check_f5bd4de48afe_22.conduct = .yes ∧ e.refutes check_f5bd4de48afe_22.conduct = .no) ∧
    (review check_f5bd4de48afe_22 e = absent check_f5bd4de48afe_22.mode ↔ eligible check_f5bd4de48afe_22 e ∧
      e.confirms check_f5bd4de48afe_22.conduct = .no ∧ e.refutes check_f5bd4de48afe_22.conduct = .yes) ∧
    (review check_f5bd4de48afe_22 e = .conflict ↔ eligible check_f5bd4de48afe_22 e ∧
      e.confirms check_f5bd4de48afe_22.conduct = .yes ∧ e.refutes check_f5bd4de48afe_22.conduct = .yes) :=
  outcomes check_f5bd4de48afe_22 e
example : tests check_f5bd4de48afe_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .rightExercised, .pending, .rightUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第九条（节选）　从事道路运输经营以及道路运输相关业务的，应当具备法律、法规和本条例规定的条件，依法取得道路运输经营许可或者进行备案，按照许可或者备案的期限、范围、种类、项目、区域和场所等事项从事经营活动。
应为事项正反记录核对
-/
def check_cf90d061170f_9 : Rule :=
  ⟨"从事道路运输经营以及道路运输相关业务的，", .duty, "具备法律、法规和本条例规定的条件，依法取得道路运输经营许可或者进行备案，按照许可或者备案的期限、范围、种类、项目、区域和场所等事项从事经营活动"⟩
theorem rule_cf90d061170f_9 (e : Evidence) :
    (review check_cf90d061170f_9 e = present check_cf90d061170f_9.mode ↔ eligible check_cf90d061170f_9 e ∧
      e.confirms check_cf90d061170f_9.conduct = .yes ∧ e.refutes check_cf90d061170f_9.conduct = .no) ∧
    (review check_cf90d061170f_9 e = absent check_cf90d061170f_9.mode ↔ eligible check_cf90d061170f_9 e ∧
      e.confirms check_cf90d061170f_9.conduct = .no ∧ e.refutes check_cf90d061170f_9.conduct = .yes) ∧
    (review check_cf90d061170f_9 e = .conflict ↔ eligible check_cf90d061170f_9 e ∧
      e.confirms check_cf90d061170f_9.conduct = .yes ∧ e.refutes check_cf90d061170f_9.conduct = .yes) :=
  outcomes check_cf90d061170f_9 e
example : tests check_cf90d061170f_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
