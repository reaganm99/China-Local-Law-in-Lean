import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第九条（节选）　列入大会议程的议案，由主席团提出关于议案的决议，
明示承办与办理环节
-/
def check_17f5b6d06518_9 : Rule :=
  ⟨"列入大会议程的议案，", false, .presidium, "主席团", .drafting, "提出关于议案的决议"⟩
theorem rule_17f5b6d06518_9 (e : Evidence) :
    review check_17f5b6d06518_9 e = .matched ↔ confirmed check_17f5b6d06518_9 e :=
  matched_iff check_17f5b6d06518_9 e
example : tests check_17f5b6d06518_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第四十八条（节选）　市人民代表大会及其常务委员会会议通过的地方必法规，由常务委员会提出地方性法规的说明，
明示承办与办理环节
-/
def check_e5f148387d01_48 : Rule :=
  ⟨"市人民代表大会及其常务委员会会议通过的地方必法规，", false, .standing, "常务委员会", .drafting, "提出地方性法规的说明"⟩
theorem rule_e5f148387d01_48 (e : Evidence) :
    review check_e5f148387d01_48 e = .matched ↔ confirmed check_e5f148387d01_48 e :=
  matched_iff check_e5f148387d01_48 e
example : tests check_e5f148387d01_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《武汉市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
原文节选
第三十三条（节选）　本条例具体应用中的问题由市人民政府负责解释。
明示承办与办理环节
-/
def check_ce65f8a77d3f_33 : Rule :=
  ⟨"本条例具体应用中的问题", false, .government, "市人民政府", .response, "负责解释"⟩
theorem rule_ce65f8a77d3f_33 (e : Evidence) :
    review check_ce65f8a77d3f_33 e = .matched ↔ confirmed check_ce65f8a77d3f_33 e :=
  matched_iff check_ce65f8a77d3f_33 e
example : tests check_ce65f8a77d3f_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第十一条（节选）　公园建设项目设计和施工，应当由具有相应资质的单位承担。
明示承办与办理环节
-/
def check_2312fd1bb6b7_11 : Rule :=
  ⟨"公园建设项目设计和施工，应当", false, .unit, "具有相应资质的单位", .operation, "承担"⟩
theorem rule_2312fd1bb6b7_11 (e : Evidence) :
    review check_2312fd1bb6b7_11 e = .matched ↔ confirmed check_2312fd1bb6b7_11 e :=
  matched_iff check_2312fd1bb6b7_11 e
example : tests check_2312fd1bb6b7_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第十四条（节选）　更新片区内的城市更新，由统筹主体统筹组织开展。
明示承办与办理环节
-/
def check_88e8154fb0b1_14 : Rule :=
  ⟨"更新片区内的城市更新，", false, .organization, "统筹主体统筹组织", .operation, "开展"⟩
theorem rule_88e8154fb0b1_14 (e : Evidence) :
    review check_88e8154fb0b1_14 e = .matched ↔ confirmed check_88e8154fb0b1_14 e :=
  matched_iff check_88e8154fb0b1_14 e
example : tests check_88e8154fb0b1_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第四十五条（节选）　对专业性强、影响重大或者跨区域的管理事项或者违法行为，由市级城市综合管理各部门指定管辖或者直接管辖。
明示承办与办理环节
-/
def check_3af3303b7a9b_45 : Rule :=
  ⟨"对专业性强、影响重大或者跨区域的管理事项或者违法行为，", false, .department, "市级城市综合管理各部门", .decision, "指定管辖或者直接管辖"⟩
theorem rule_3af3303b7a9b_45 (e : Evidence) :
    review check_3af3303b7a9b_45 e = .matched ↔ confirmed check_3af3303b7a9b_45 e :=
  matched_iff check_3af3303b7a9b_45 e
example : tests check_3af3303b7a9b_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第五十六条（节选）　其中，属于经国务院或者省人民政府批准的城市管理相对集中行政处罚权范围的行政处罚，由城市综合管理主管部门实施。
明示承办与办理环节
-/
def check_3af3303b7a9b_56 : Rule :=
  ⟨"其中，属于经国务院或者省人民政府批准的城市管理相对集中行政处罚权范围的行政处罚，", false, .department, "城市综合管理主管部门", .operation, "实施"⟩
theorem rule_3af3303b7a9b_56 (e : Evidence) :
    review check_3af3303b7a9b_56 e = .matched ↔ confirmed check_3af3303b7a9b_56 e :=
  matched_iff check_3af3303b7a9b_56 e
example : tests check_3af3303b7a9b_56 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第三十五条（节选）　本条例具体应用的问题由市民族事务行政主管部门负责解释。
明示承办与办理环节
-/
def check_99f506cd5744_35 : Rule :=
  ⟨"本条例具体应用的问题", false, .department, "市民族事务行政主管部门", .response, "负责解释"⟩
theorem rule_99f506cd5744_35 (e : Evidence) :
    review check_99f506cd5744_35 e = .matched ↔ confirmed check_99f506cd5744_35 e :=
  matched_iff check_99f506cd5744_35 e
example : tests check_99f506cd5744_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第三十九条（节选）　解除劳动关系的，由劳动保障部门责令恢复原工作，
明示承办与办理环节
-/
def check_045fd4103b9f_39 : Rule :=
  ⟨"解除劳动关系的，", false, .department, "劳动保障部门", .order, "责令恢复原工作"⟩
theorem rule_045fd4103b9f_39 (e : Evidence) :
    review check_045fd4103b9f_39 e = .matched ↔ confirmed check_045fd4103b9f_39 e :=
  matched_iff check_045fd4103b9f_39 e
example : tests check_045fd4103b9f_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
原文节选
第三十六条（节选）　建筑物所有权人或者使用人违反本条例规定，擅自改变建筑节能设施，降低建筑节能标准，影响公共利益和他人合法权益的，由建设主管部门责令改正，
明示承办与办理环节
-/
def check_72b048b017f6_36 : Rule :=
  ⟨"建筑物所有权人或者使用人违反本条例规定，擅自改变建筑节能设施，降低建筑节能标准，影响公共利益和他人合法权益的，", false, .department, "建设主管部门", .order, "责令改正"⟩
theorem rule_72b048b017f6_36 (e : Evidence) :
    review check_72b048b017f6_36 e = .matched ↔ confirmed check_72b048b017f6_36 e :=
  matched_iff check_72b048b017f6_36 e
example : tests check_72b048b017f6_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《武汉市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181821b26290182237298e623c8
原文节选
第二十八条（节选）　单位或者个人在开发建设过程中造成水土流失不进行治理的，由区级以上人民政府水行政部门责令限期治理；
明示承办与办理环节
-/
def check_e86d94a9dbed_28 : Rule :=
  ⟨"单位或者个人在开发建设过程中造成水土流失不进行治理的，", false, .department, "区级以上人民政府水行政部门", .order, "责令限期治理"⟩
theorem rule_e86d94a9dbed_28 (e : Evidence) :
    review check_e86d94a9dbed_28 e = .matched ↔ confirmed check_e86d94a9dbed_28 e :=
  matched_iff check_e86d94a9dbed_28 e
example : tests check_e86d94a9dbed_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第四十七条（节选）　测绘成果质量不合格的，由测绘主管部门责令测绘单位补测或者重测；
明示承办与办理环节
-/
def check_b34aa2023799_47 : Rule :=
  ⟨"测绘成果质量不合格的，", false, .department, "测绘主管部门", .order, "责令测绘单位补测或者重测"⟩
theorem rule_b34aa2023799_47 (e : Evidence) :
    review check_b34aa2023799_47 e = .matched ↔ confirmed check_b34aa2023799_47 e :=
  matched_iff check_b34aa2023799_47 e
example : tests check_b34aa2023799_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第五十三条（节选）　燃气器具安装维修企业的安装维修行为达不到标准的，由燃气主管部门督促整改；
明示承办与办理环节
-/
def check_6d4f35d209c5_53 : Rule :=
  ⟨"燃气器具安装维修企业的安装维修行为达不到标准的，", false, .department, "燃气主管部门", .supervision, "督促整改"⟩
theorem rule_6d4f35d209c5_53 (e : Evidence) :
    review check_6d4f35d209c5_53 e = .matched ↔ confirmed check_6d4f35d209c5_53 e :=
  matched_iff check_6d4f35d209c5_53 e
example : tests check_6d4f35d209c5_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《武汉市禁止生产销售使用含磷洗涤用品规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6155784201615685f4410217
原文节选
第七条（节选）　既有生产含磷洗涤用品的企业，由所在地的区人民政府责令限期整改或者转产。
明示承办与办理环节
-/
def check_4ed78de65167_7 : Rule :=
  ⟨"既有生产含磷洗涤用品的企业，", false, .government, "所在地的区人民政府", .order, "责令限期整改或者转产"⟩
theorem rule_4ed78de65167_7 (e : Evidence) :
    review check_4ed78de65167_7 e = .matched ↔ confirmed check_4ed78de65167_7 e :=
  matched_iff check_4ed78de65167_7 e
example : tests check_4ed78de65167_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第四十条（节选）　本条例具体应用问题由武汉市人民政府负责解释。
明示承办与办理环节
-/
def check_159c8e3f5e67_40 : Rule :=
  ⟨"本条例具体应用问题", false, .government, "武汉市人民政府", .response, "负责解释"⟩
theorem rule_159c8e3f5e67_40 (e : Evidence) :
    review check_159c8e3f5e67_40 e = .matched ↔ confirmed check_159c8e3f5e67_40 e :=
  matched_iff check_159c8e3f5e67_40 e
example : tests check_159c8e3f5e67_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
