import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《沈阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d51e513e
原文节选
第十六条（节选）　携犬乘坐小型出租汽车时，应当征得驾驶员同意。
应为事项正反记录核对
-/
def check_c11c48ceb4c5_16 : Rule :=
  ⟨"携犬乘坐小型出租汽车时，", .duty, "征得驾驶员同意"⟩
theorem rule_c11c48ceb4c5_16 (e : Evidence) :
    (review check_c11c48ceb4c5_16 e = present check_c11c48ceb4c5_16.mode ↔ eligible check_c11c48ceb4c5_16 e ∧
      e.confirms check_c11c48ceb4c5_16.conduct = .yes ∧ e.refutes check_c11c48ceb4c5_16.conduct = .no) ∧
    (review check_c11c48ceb4c5_16 e = absent check_c11c48ceb4c5_16.mode ↔ eligible check_c11c48ceb4c5_16 e ∧
      e.confirms check_c11c48ceb4c5_16.conduct = .no ∧ e.refutes check_c11c48ceb4c5_16.conduct = .yes) ∧
    (review check_c11c48ceb4c5_16 e = .conflict ↔ eligible check_c11c48ceb4c5_16 e ∧
      e.confirms check_c11c48ceb4c5_16.conduct = .yes ∧ e.refutes check_c11c48ceb4c5_16.conduct = .yes) :=
  outcomes check_c11c48ceb4c5_16 e
example : tests check_c11c48ceb4c5_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第六十六条（节选）　地方性法规修改后，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_cbc36c1f145c_66 : Rule :=
  ⟨"地方性法规修改后，", .duty, "公布新的地方性法规文本"⟩
theorem rule_cbc36c1f145c_66 (e : Evidence) :
    (review check_cbc36c1f145c_66 e = present check_cbc36c1f145c_66.mode ↔ eligible check_cbc36c1f145c_66 e ∧
      e.confirms check_cbc36c1f145c_66.conduct = .yes ∧ e.refutes check_cbc36c1f145c_66.conduct = .no) ∧
    (review check_cbc36c1f145c_66 e = absent check_cbc36c1f145c_66.mode ↔ eligible check_cbc36c1f145c_66 e ∧
      e.confirms check_cbc36c1f145c_66.conduct = .no ∧ e.refutes check_cbc36c1f145c_66.conduct = .yes) ∧
    (review check_cbc36c1f145c_66 e = .conflict ↔ eligible check_cbc36c1f145c_66 e ∧
      e.confirms check_cbc36c1f145c_66.conduct = .yes ∧ e.refutes check_cbc36c1f145c_66.conduct = .yes) :=
  outcomes check_cbc36c1f145c_66 e
example : tests check_cbc36c1f145c_66 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第十七条（节选）　在城市、镇规划区内进行建筑物、构筑物、道路、管线和其他工程建设的以及在乡、村规划区内国有建设用地上的建设项目，建设单位或者个人应当向城乡规划主管部门申请办理建设工程规划许可证。
应为事项正反记录核对
-/
def check_3b41a35a9a30_17 : Rule :=
  ⟨"在城市、镇规划区内进行建筑物、构筑物、道路、管线和其他工程建设的以及在乡、村规划区内国有建设用地上的建设项目，建设单位或者个人", .duty, "向城乡规划主管部门申请办理建设工程规划许可证"⟩
theorem rule_3b41a35a9a30_17 (e : Evidence) :
    (review check_3b41a35a9a30_17 e = present check_3b41a35a9a30_17.mode ↔ eligible check_3b41a35a9a30_17 e ∧
      e.confirms check_3b41a35a9a30_17.conduct = .yes ∧ e.refutes check_3b41a35a9a30_17.conduct = .no) ∧
    (review check_3b41a35a9a30_17 e = absent check_3b41a35a9a30_17.mode ↔ eligible check_3b41a35a9a30_17 e ∧
      e.confirms check_3b41a35a9a30_17.conduct = .no ∧ e.refutes check_3b41a35a9a30_17.conduct = .yes) ∧
    (review check_3b41a35a9a30_17 e = .conflict ↔ eligible check_3b41a35a9a30_17 e ∧
      e.confirms check_3b41a35a9a30_17.conduct = .yes ∧ e.refutes check_3b41a35a9a30_17.conduct = .yes) :=
  outcomes check_3b41a35a9a30_17 e
example : tests check_3b41a35a9a30_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第十二条（节选）　新城区、居民区、商务区、大型公共活动场所、机场、火车站、长途汽车客运站、轨道交通主要换乘站等建设项目，建设单位应当按照城市规划要求配套建设公共汽车客运设施。
应为事项正反记录核对
-/
def check_d2495461dbe2_12 : Rule :=
  ⟨"新城区、居民区、商务区、大型公共活动场所、机场、火车站、长途汽车客运站、轨道交通主要换乘站等建设项目，建设单位", .duty, "按照城市规划要求配套建设公共汽车客运设施"⟩
theorem rule_d2495461dbe2_12 (e : Evidence) :
    (review check_d2495461dbe2_12 e = present check_d2495461dbe2_12.mode ↔ eligible check_d2495461dbe2_12 e ∧
      e.confirms check_d2495461dbe2_12.conduct = .yes ∧ e.refutes check_d2495461dbe2_12.conduct = .no) ∧
    (review check_d2495461dbe2_12 e = absent check_d2495461dbe2_12.mode ↔ eligible check_d2495461dbe2_12 e ∧
      e.confirms check_d2495461dbe2_12.conduct = .no ∧ e.refutes check_d2495461dbe2_12.conduct = .yes) ∧
    (review check_d2495461dbe2_12 e = .conflict ↔ eligible check_d2495461dbe2_12 e ∧
      e.confirms check_d2495461dbe2_12.conduct = .yes ∧ e.refutes check_d2495461dbe2_12.conduct = .yes) :=
  outcomes check_d2495461dbe2_12 e
example : tests check_d2495461dbe2_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《沈阳市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802089a4397
原文节选
第八条（节选）　工会劳动法律监督工作应当坚持依法监督，实事求是，依靠群众，与有关部门密切合作的原则。
应为事项正反记录核对
-/
def check_fe5935cf430c_8 : Rule :=
  ⟨"工会劳动法律监督工作", .duty, "坚持依法监督，实事求是，依靠群众，与有关部门密切合作的原则"⟩
theorem rule_fe5935cf430c_8 (e : Evidence) :
    (review check_fe5935cf430c_8 e = present check_fe5935cf430c_8.mode ↔ eligible check_fe5935cf430c_8 e ∧
      e.confirms check_fe5935cf430c_8.conduct = .yes ∧ e.refutes check_fe5935cf430c_8.conduct = .no) ∧
    (review check_fe5935cf430c_8 e = absent check_fe5935cf430c_8.mode ↔ eligible check_fe5935cf430c_8 e ∧
      e.confirms check_fe5935cf430c_8.conduct = .no ∧ e.refutes check_fe5935cf430c_8.conduct = .yes) ∧
    (review check_fe5935cf430c_8 e = .conflict ↔ eligible check_fe5935cf430c_8 e ∧
      e.confirms check_fe5935cf430c_8.conduct = .yes ∧ e.refutes check_fe5935cf430c_8.conduct = .yes) :=
  outcomes check_fe5935cf430c_8 e
example : tests check_fe5935cf430c_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《沈阳市市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb4c6c2a23d6
原文节选
第七条（节选）　建设单位应当根据项目情况和自身管理能力等，合理选择市政工程建设组织实施方式。
应为事项正反记录核对
-/
def check_62c7126ac2c4_7 : Rule :=
  ⟨"建设单位", .duty, "根据项目情况和自身管理能力等，合理选择市政工程建设组织实施方式"⟩
theorem rule_62c7126ac2c4_7 (e : Evidence) :
    (review check_62c7126ac2c4_7 e = present check_62c7126ac2c4_7.mode ↔ eligible check_62c7126ac2c4_7 e ∧
      e.confirms check_62c7126ac2c4_7.conduct = .yes ∧ e.refutes check_62c7126ac2c4_7.conduct = .no) ∧
    (review check_62c7126ac2c4_7 e = absent check_62c7126ac2c4_7.mode ↔ eligible check_62c7126ac2c4_7 e ∧
      e.confirms check_62c7126ac2c4_7.conduct = .no ∧ e.refutes check_62c7126ac2c4_7.conduct = .yes) ∧
    (review check_62c7126ac2c4_7 e = .conflict ↔ eligible check_62c7126ac2c4_7 e ∧
      e.confirms check_62c7126ac2c4_7.conduct = .yes ∧ e.refutes check_62c7126ac2c4_7.conduct = .yes) :=
  outcomes check_62c7126ac2c4_7 e
example : tests check_62c7126ac2c4_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文节选
第十条（节选）　建设单位应当遵守国家有关基本建设程序、工期、质量、安全、节能等方面的法律法规以及工程建设强制性标准，将建筑工程发包给具有相应资质条件的承包单位。
应为事项正反记录核对
-/
def check_8c80b917b285_10 : Rule :=
  ⟨"建设单位", .duty, "遵守国家有关基本建设程序、工期、质量、安全、节能等方面的法律法规以及工程建设强制性标准，将建筑工程发包给具有相应资质条件的承包单位"⟩
theorem rule_8c80b917b285_10 (e : Evidence) :
    (review check_8c80b917b285_10 e = present check_8c80b917b285_10.mode ↔ eligible check_8c80b917b285_10 e ∧
      e.confirms check_8c80b917b285_10.conduct = .yes ∧ e.refutes check_8c80b917b285_10.conduct = .no) ∧
    (review check_8c80b917b285_10 e = absent check_8c80b917b285_10.mode ↔ eligible check_8c80b917b285_10 e ∧
      e.confirms check_8c80b917b285_10.conduct = .no ∧ e.refutes check_8c80b917b285_10.conduct = .yes) ∧
    (review check_8c80b917b285_10 e = .conflict ↔ eligible check_8c80b917b285_10 e ∧
      e.confirms check_8c80b917b285_10.conduct = .yes ∧ e.refutes check_8c80b917b285_10.conduct = .yes) :=
  outcomes check_8c80b917b285_10 e
example : tests check_8c80b917b285_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《沈阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c61ae1a9569f1
原文节选
第十三条（节选）　海绵城市建设中低影响开发设施应当与建设项目的主体工程同时规划设计、同时施工、同时投入使用。
应为事项正反记录核对
-/
def check_a94f6905ce35_13 : Rule :=
  ⟨"海绵城市建设中低影响开发设施", .duty, "与建设项目的主体工程同时规划设计、同时施工、同时投入使用"⟩
theorem rule_a94f6905ce35_13 (e : Evidence) :
    (review check_a94f6905ce35_13 e = present check_a94f6905ce35_13.mode ↔ eligible check_a94f6905ce35_13 e ∧
      e.confirms check_a94f6905ce35_13.conduct = .yes ∧ e.refutes check_a94f6905ce35_13.conduct = .no) ∧
    (review check_a94f6905ce35_13 e = absent check_a94f6905ce35_13.mode ↔ eligible check_a94f6905ce35_13 e ∧
      e.confirms check_a94f6905ce35_13.conduct = .no ∧ e.refutes check_a94f6905ce35_13.conduct = .yes) ∧
    (review check_a94f6905ce35_13 e = .conflict ↔ eligible check_a94f6905ce35_13 e ∧
      e.confirms check_a94f6905ce35_13.conduct = .yes ∧ e.refutes check_a94f6905ce35_13.conduct = .yes) :=
  outcomes check_a94f6905ce35_13 e
example : tests check_a94f6905ce35_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
