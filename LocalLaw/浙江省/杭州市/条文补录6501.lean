import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文节选
第四十五条（节选）　违反本条例规定的行为依法应当给予降低资质等级和吊销资质证书的行政处罚的，由颁发资质证书的机关决定。
明示承办与办理环节
-/
def check_80fadcb6927e_45 : Rule :=
  ⟨"违反本条例规定的行为依法应当给予降低资质等级和吊销资质证书的行政处罚的，", false, .body, "颁发资质证书的机关", .decision, "决定"⟩
theorem rule_80fadcb6927e_45 (e : Evidence) :
    review check_80fadcb6927e_45 e = .matched ↔ confirmed check_80fadcb6927e_45 e :=
  matched_iff check_80fadcb6927e_45 e
example : tests check_80fadcb6927e_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《杭州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301670727af52145f
原文节选
第二十五条（节选）　对违反本条例第九条规定的个人，由有关控烟监管部门责令立即改正，
明示承办与办理环节
-/
def check_7fbaf7880c02_25 : Rule :=
  ⟨"对违反本条例第九条规定的个人，", false, .department, "有关控烟监管部门", .order, "责令立即改正"⟩
theorem rule_7fbaf7880c02_25 (e : Evidence) :
    review check_7fbaf7880c02_25 e = .matched ↔ confirmed check_7fbaf7880c02_25 e :=
  matched_iff check_7fbaf7880c02_25 e
example : tests check_7fbaf7880c02_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第二十九条（节选）　公共汽车客运线路的首末班车营运时间由道路运输管理机构作出规定。
明示承办与办理环节
-/
def check_817154cf3755_29 : Rule :=
  ⟨"公共汽车客运线路的首末班车营运时间", false, .agency, "道路运输管理机构", .decision, "作出规定"⟩
theorem rule_817154cf3755_29 (e : Evidence) :
    review check_817154cf3755_29 e = .matched ↔ confirmed check_817154cf3755_29 e :=
  matched_iff check_817154cf3755_29 e
example : tests check_817154cf3755_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《杭州市农村集体经济组织财务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd0d21d4750fe
原文节选
第二十条（节选）　各级人民政府及其有关部门的工作人员在农村集体经济组织财务监督管理工作中滥用职权、徇私舞弊或者玩忽职守的，由有权机关依法处理。
明示承办与办理环节
-/
def check_e52333f8db5c_20 : Rule :=
  ⟨"各级人民政府及其有关部门的工作人员在农村集体经济组织财务监督管理工作中滥用职权、徇私舞弊或者玩忽职守的，", false, .body, "有权机关", .response, "依法处理"⟩
theorem rule_e52333f8db5c_20 (e : Evidence) :
    review check_e52333f8db5c_20 e = .matched ↔ confirmed check_e52333f8db5c_20 e :=
  matched_iff check_e52333f8db5c_20 e
example : tests check_e52333f8db5c_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第三十九条（节选）　违反本办法第二十六条、第三十三条、第三十四条、第三十五条、第三十六条规定的，由地名主管部门责令其限期改正；
明示承办与办理环节
-/
def check_de0b118bafec_39 : Rule :=
  ⟨"违反本办法第二十六条、第三十三条、第三十四条、第三十五条、第三十六条规定的，", false, .department, "地名主管部门", .order, "责令其限期改正"⟩
theorem rule_de0b118bafec_39 (e : Evidence) :
    review check_de0b118bafec_39 e = .matched ↔ confirmed check_de0b118bafec_39 e :=
  matched_iff check_de0b118bafec_39 e
example : tests check_de0b118bafec_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第四十条（节选）　地名标志设置人未按规定设置地名标志的，由地名主管部门责令其限期设置，
明示承办与办理环节
-/
def check_de0b118bafec_40 : Rule :=
  ⟨"地名标志设置人未按规定设置地名标志的，", false, .department, "地名主管部门", .order, "责令其限期设置"⟩
theorem rule_de0b118bafec_40 (e : Evidence) :
    review check_de0b118bafec_40 e = .matched ↔ confirmed check_de0b118bafec_40 e :=
  matched_iff check_de0b118bafec_40 e
example : tests check_de0b118bafec_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第四十一条（节选）　违反本办法规定，越权审批或者违法审批地名的，由上级主管部门责令纠正或者予以撤销；
明示承办与办理环节
-/
def check_de0b118bafec_41 : Rule :=
  ⟨"违反本办法规定，越权审批或者违法审批地名的，", false, .department, "上级主管部门", .order, "责令纠正或者予以撤销"⟩
theorem rule_de0b118bafec_41 (e : Evidence) :
    review check_de0b118bafec_41 e = .matched ↔ confirmed check_de0b118bafec_41 e :=
  matched_iff check_de0b118bafec_41 e
example : tests check_de0b118bafec_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第十二条（节选）　杭州市城市总体规划由市人民政府组织编制，
明示承办与办理环节
-/
def check_6e1d1f706004_12 : Rule :=
  ⟨"杭州市城市总体规划", false, .government, "市人民政府", .operation, "组织编制"⟩
theorem rule_6e1d1f706004_12 (e : Evidence) :
    review check_6e1d1f706004_12 e = .matched ↔ confirmed check_6e1d1f706004_12 e :=
  matched_iff check_6e1d1f706004_12 e
example : tests check_6e1d1f706004_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第十四条（节选）　县（市）人民政府所在地镇以外其他镇的总体规划，由镇人民政府组织编制，
明示承办与办理环节
-/
def check_6e1d1f706004_14 : Rule :=
  ⟨"县（市）人民政府所在地镇以外其他镇的总体规划，", false, .government, "镇人民政府", .operation, "组织编制"⟩
theorem rule_6e1d1f706004_14 (e : Evidence) :
    review check_6e1d1f706004_14 e = .matched ↔ confirmed check_6e1d1f706004_14 e :=
  matched_iff check_6e1d1f706004_14 e
example : tests check_6e1d1f706004_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第四十九条（节选）　在乡、村庄规划区范围内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，由乡（镇）人民政府责令停止建设、限期改正；
明示承办与办理环节
-/
def check_6e1d1f706004_49 : Rule :=
  ⟨"在乡、村庄规划区范围内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，", false, .government, "乡（镇）人民政府", .order, "责令停止建设、限期改正"⟩
theorem rule_6e1d1f706004_49 (e : Evidence) :
    review check_6e1d1f706004_49 e = .matched ↔ confirmed check_6e1d1f706004_49 e :=
  matched_iff check_6e1d1f706004_49 e
example : tests check_6e1d1f706004_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《杭州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec94422c4d
原文节选
第二十二条（节选）　涉嫌犯罪的，由司法机关依法处理。
明示承办与办理环节
-/
def check_b19ab68d1b0c_22 : Rule :=
  ⟨"涉嫌犯罪的，", false, .body, "司法机关", .response, "依法处理"⟩
theorem rule_b19ab68d1b0c_22 (e : Evidence) :
    review check_b19ab68d1b0c_22 e = .matched ↔ confirmed check_b19ab68d1b0c_22 e :=
  matched_iff check_b19ab68d1b0c_22 e
example : tests check_b19ab68d1b0c_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第十五条（节选）　按照有关规定已完成土地征收但暂不实施建设的城市道路用地，征收主管部门应当将其范围告知市政设施主管部门，由征收实施单位负责临时绿化或者硬化，
明示承办与办理环节
-/
def check_8afb9d0ad596_15 : Rule :=
  ⟨"按照有关规定已完成土地征收但暂不实施建设的城市道路用地，征收主管部门应当将其范围告知市政设施主管部门，", false, .unit, "征收实施单位", .operation, "负责临时绿化或者硬化"⟩
theorem rule_8afb9d0ad596_15 (e : Evidence) :
    review check_8afb9d0ad596_15 e = .matched ↔ confirmed check_8afb9d0ad596_15 e :=
  matched_iff check_8afb9d0ad596_15 e
example : tests check_8afb9d0ad596_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文节选
第三十一条（节选）　本条例规定的行政处罚权，由市容环卫主管部门实施。
明示承办与办理环节
-/
def check_614877fca674_31 : Rule :=
  ⟨"本条例规定的行政处罚权，", false, .department, "市容环卫主管部门", .operation, "实施"⟩
theorem rule_614877fca674_31 (e : Evidence) :
    review check_614877fca674_31 e = .matched ↔ confirmed check_614877fca674_31 e :=
  matched_iff check_614877fca674_31 e
example : tests check_614877fca674_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《杭州市文物保护管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbaec1bf5
原文节选
第四条（节选）　尚未公布为文物保护单位的文物古迹，经市、县（市）文物行政管理部门核定，具有历史、艺术、科学价值的，由当地文物行政管理部门确定公布为文物保护点，
明示承办与办理环节
-/
def check_a32a112b6f94_4 : Rule :=
  ⟨"尚未公布为文物保护单位的文物古迹，经市、县（市）文物行政管理部门核定，具有历史、艺术、科学价值的，", false, .department, "当地文物行政管理部门", .decision, "确定公布为文物保护点"⟩
theorem rule_a32a112b6f94_4 (e : Evidence) :
    review check_a32a112b6f94_4 e = .matched ↔ confirmed check_a32a112b6f94_4 e :=
  matched_iff check_a32a112b6f94_4 e
example : tests check_a32a112b6f94_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《杭州市文物保护管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbaec1bf5
原文节选
第七条（节选）　对经文物行政部门会同有关部门认定后同意拆除但部分构件具有文物价值的建筑物、构筑物，由文物行政管理部门监督拆除。
明示承办与办理环节
-/
def check_a32a112b6f94_7 : Rule :=
  ⟨"对经文物行政部门会同有关部门认定后同意拆除但部分构件具有文物价值的建筑物、构筑物，", false, .department, "文物行政管理部门", .supervision, "监督拆除"⟩
theorem rule_a32a112b6f94_7 (e : Evidence) :
    review check_a32a112b6f94_7 e = .matched ↔ confirmed check_a32a112b6f94_7 e :=
  matched_iff check_a32a112b6f94_7 e
example : tests check_a32a112b6f94_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《杭州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128531d3912bf
原文节选
第二十八条（节选）　违反本条例第二十条第二款规定，由卫生行政主管部门责令改正。
明示承办与办理环节
-/
def check_e7f66d2f8b24_28 : Rule :=
  ⟨"违反本条例第二十条第二款规定，", false, .department, "卫生行政主管部门", .order, "责令改正"⟩
theorem rule_e7f66d2f8b24_28 (e : Evidence) :
    review check_e7f66d2f8b24_28 e = .matched ↔ confirmed check_e7f66d2f8b24_28 e :=
  matched_iff check_e7f66d2f8b24_28 e
example : tests check_e7f66d2f8b24_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文节选
第二十七条（节选）　西湖内的码头、湖坎、堤坝、涵洞、闸门、引水工程等设施，由西湖水域管理机构负责维护管理，
明示承办与办理环节
-/
def check_e397102dc86f_27 : Rule :=
  ⟨"西湖内的码头、湖坎、堤坝、涵洞、闸门、引水工程等设施，", false, .agency, "西湖水域管理机构", .operation, "负责维护管理"⟩
theorem rule_e397102dc86f_27 (e : Evidence) :
    review check_e397102dc86f_27 e = .matched ↔ confirmed check_e397102dc86f_27 e :=
  matched_iff check_e397102dc86f_27 e
example : tests check_e397102dc86f_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《杭州市西湖龙井茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47
原文节选
第九条（节选）　每年西湖龙井茶鲜叶的实际开采日根据当年龙井群体种、龙井43等茶叶生长状况和天气情况确定，由市人民政府统一发布。
明示承办与办理环节
-/
def check_102a912afffd_9 : Rule :=
  ⟨"每年西湖龙井茶鲜叶的实际开采日根据当年龙井群体种、龙井43等茶叶生长状况和天气情况确定，", false, .government, "市人民政府", .publication, "统一发布"⟩
theorem rule_102a912afffd_9 (e : Evidence) :
    review check_102a912afffd_9 e = .matched ↔ confirmed check_102a912afffd_9 e :=
  matched_iff check_102a912afffd_9 e
example : tests check_102a912afffd_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《杭州市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cabaa1be9
原文节选
第二十一条（节选）　对遗弃、走失和被没收的犬只，由市犬类主管部门统一处理。
明示承办与办理环节
-/
def check_f08faaa45063_21 : Rule :=
  ⟨"对遗弃、走失和被没收的犬只，", false, .department, "市犬类主管部门", .response, "统一处理"⟩
theorem rule_f08faaa45063_21 (e : Evidence) :
    review check_f08faaa45063_21 e = .matched ↔ confirmed check_f08faaa45063_21 e :=
  matched_iff check_f08faaa45063_21 e
example : tests check_f08faaa45063_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第三条（节选）　西湖风景名胜区及其外围保护地带以国务院批准的《杭州西湖风景名胜区总体规划》划定的范围为准，由杭州市人民政府予以公示，
明示承办与办理环节
-/
def check_c7039608f55f_3 : Rule :=
  ⟨"西湖风景名胜区及其外围保护地带以国务院批准的《杭州西湖风景名胜区总体规划》划定的范围为准，", false, .government, "杭州市人民政府", .publication, "予以公示"⟩
theorem rule_c7039608f55f_3 (e : Evidence) :
    review check_c7039608f55f_3 e = .matched ↔ confirmed check_c7039608f55f_3 e :=
  matched_iff check_c7039608f55f_3 e
example : tests check_c7039608f55f_3 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

end LocalLaw.Supplement
