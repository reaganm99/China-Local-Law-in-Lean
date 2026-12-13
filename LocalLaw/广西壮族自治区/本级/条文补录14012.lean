import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第十四条（节选）　闭会期间提出的建议、批评和意见由自治区人民代表大会常务委员会代表工作机构受理。
明示承办与办理环节
-/
def check_0dc394c97bb9_14 : Rule :=
  ⟨"闭会期间提出的建议、批评和意见", false, .agency, "自治区人民代表大会常务委员会代表工作机构", .operation, "受理"⟩
theorem rule_0dc394c97bb9_14 (e : Evidence) :
    review check_0dc394c97bb9_14 e = .matched ↔ confirmed check_0dc394c97bb9_14 e :=
  matched_iff check_0dc394c97bb9_14 e
example : tests check_0dc394c97bb9_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《广西壮族自治区农业环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb500030e1f51
原文节选
第二十六条（节选）　罚款的具体办法由自治区人民政府制定。
明示承办与办理环节
-/
def check_38c2bb4ab0e1_26 : Rule :=
  ⟨"罚款的具体办法", false, .government, "自治区人民政府", .drafting, "制定"⟩
theorem rule_38c2bb4ab0e1_26 (e : Evidence) :
    review check_38c2bb4ab0e1_26 e = .matched ↔ confirmed check_38c2bb4ab0e1_26 e :=
  matched_iff check_38c2bb4ab0e1_26 e
example : tests check_38c2bb4ab0e1_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第十二条（节选）　农村公路调整为城市道路的，县道由设区的市人民政府批准，
明示承办与办理环节
-/
def check_b794883fe0ab_12 : Rule :=
  ⟨"农村公路调整为城市道路的，县道", false, .government, "设区的市人民政府", .approval, "批准"⟩
theorem rule_b794883fe0ab_12 (e : Evidence) :
    review check_b794883fe0ab_12 e = .matched ↔ confirmed check_b794883fe0ab_12 e :=
  matched_iff check_b794883fe0ab_12 e
example : tests check_b794883fe0ab_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第四十一条（节选）　本条例规定的罚款，五千元以下的，由县级开发主管部门决定，
明示承办与办理环节
-/
def check_9dd09d1d19e5_41 : Rule :=
  ⟨"本条例规定的罚款，五千元以下的，", false, .department, "县级开发主管部门", .decision, "决定"⟩
theorem rule_9dd09d1d19e5_41 (e : Evidence) :
    review check_9dd09d1d19e5_41 e = .matched ↔ confirmed check_9dd09d1d19e5_41 e :=
  matched_iff check_9dd09d1d19e5_41 e
example : tests check_9dd09d1d19e5_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第三十九条（节选）　违反本办法第二十四条规定，侵害妇女在农村土地承包经营、集体经济组织收益分配、股权分配、土地征收或者征用补偿费使用以及宅基地使用等方面的合法权益的，由乡镇人民政府依法调解；
明示承办与办理环节
-/
def check_33663d30cb0a_39 : Rule :=
  ⟨"违反本办法第二十四条规定，侵害妇女在农村土地承包经营、集体经济组织收益分配、股权分配、土地征收或者征用补偿费使用以及宅基地使用等方面的合法权益的，", false, .government, "乡镇人民政府", .response, "依法调解"⟩
theorem rule_33663d30cb0a_39 (e : Evidence) :
    review check_33663d30cb0a_39 e = .matched ↔ confirmed check_33663d30cb0a_39 e :=
  matched_iff check_33663d30cb0a_39 e
example : tests check_33663d30cb0a_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第三十六条（节选）　未按照本办法第九条第二款规定履行不招标情形确认手续的,由有关行政监督部门责令限期改正,向监察机关和有关行政主管部门通报,并依法在信用记录公示平台上进行公告;对政府投资的项目,暂停项目建设或者暂停投资安排。
明示承办与办理环节
-/
def check_a840c81e489b_36 : Rule :=
  ⟨"未按照本办法第九条第二款规定履行不招标情形确认手续的,", false, .department, "有关行政监督部门", .order, "责令限期改正,向监察机关和有关行政主管部门通报,并依法在信用记录公示平台上进行公告;对政府投资的项目,暂停项目建设或者暂停投资安排"⟩
theorem rule_a840c81e489b_36 (e : Evidence) :
    review check_a840c81e489b_36 e = .matched ↔ confirmed check_a840c81e489b_36 e :=
  matched_iff check_a840c81e489b_36 e
example : tests check_a840c81e489b_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第四十二条（节选）　本办法规定的行政处罚，由县级以上人民政府林业主管部门实施。
明示承办与办理环节
-/
def check_62b6d113b4d1_42 : Rule :=
  ⟨"本办法规定的行政处罚，", false, .department, "县级以上人民政府林业主管部门", .operation, "实施"⟩
theorem rule_62b6d113b4d1_42 (e : Evidence) :
    review check_62b6d113b4d1_42 e = .matched ↔ confirmed check_62b6d113b4d1_42 e :=
  matched_iff check_62b6d113b4d1_42 e
example : tests check_62b6d113b4d1_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第二十九条（节选）　自治区、设区的市人民政府直接管理的开发区，由其内设机构负责统计，
明示承办与办理环节
-/
def check_be749c895b3d_29 : Rule :=
  ⟨"自治区、设区的市人民政府直接管理的开发区，", false, .agency, "其内设机构", .operation, "负责统计"⟩
theorem rule_be749c895b3d_29 (e : Evidence) :
    review check_be749c895b3d_29 e = .matched ↔ confirmed check_be749c895b3d_29 e :=
  matched_iff check_be749c895b3d_29 e
example : tests check_be749c895b3d_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第十五条（节选）　灌区水利工程的干渠、支渠由水利工程管理单位负责管理；
明示承办与办理环节
-/
def check_2a70b631d5a6_15 : Rule :=
  ⟨"灌区水利工程的干渠、支渠", false, .unit, "水利工程管理单位", .operation, "负责管理"⟩
theorem rule_2a70b631d5a6_15 (e : Evidence) :
    review check_2a70b631d5a6_15 e = .matched ↔ confirmed check_2a70b631d5a6_15 e :=
  matched_iff check_2a70b631d5a6_15 e
example : tests check_2a70b631d5a6_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《广西壮族自治区红树林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893
原文节选
第三十条（节选）　违法行为人因被宣告破产等原因丧失履行能力的，由县级以上人民政府组织实施补种或者恢复、重建湿地。
明示承办与办理环节
-/
def check_22f85990662f_30 : Rule :=
  ⟨"违法行为人因被宣告破产等原因丧失履行能力的，", false, .government, "县级以上人民政府", .operation, "组织实施补种或者恢复、重建湿地"⟩
theorem rule_22f85990662f_30 (e : Evidence) :
    review check_22f85990662f_30 e = .matched ↔ confirmed check_22f85990662f_30 e :=
  matched_iff check_22f85990662f_30 e
example : tests check_22f85990662f_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《广西壮族自治区统计监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb501e2f61f77
原文节选
第二十一条（节选）　需要责令暂停营业的，由县级以上人民政府统计机构将处罚意见转送工商行政管理部门依法决定。
明示承办与办理环节
-/
def check_a95482820f0a_21 : Rule :=
  ⟨"需要责令暂停营业的，", false, .department, "县级以上人民政府统计机构将处罚意见转送工商行政管理部门", .decision, "依法决定"⟩
theorem rule_a95482820f0a_21 (e : Evidence) :
    review check_a95482820f0a_21 e = .matched ↔ confirmed check_a95482820f0a_21 e :=
  matched_iff check_a95482820f0a_21 e
example : tests check_a95482820f0a_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第十五条（节选）　逾期不整改或者整改后仍达不到规定条件的，由原发证机关撤销其蚕种生产、经营许可证。
明示承办与办理环节
-/
def check_8917d8171631_15 : Rule :=
  ⟨"逾期不整改或者整改后仍达不到规定条件的，", false, .body, "原发证机关", .response, "撤销其蚕种生产、经营许可证"⟩
theorem rule_8917d8171631_15 (e : Evidence) :
    review check_8917d8171631_15 e = .matched ↔ confirmed check_8917d8171631_15 e :=
  matched_iff check_8917d8171631_15 e
example : tests check_8917d8171631_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广西壮族自治区钟乳石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5
原文节选
第三十条（节选）　违反本条例第十九条第一款规定，未携带采矿许可证的，由县级以上自然资源主管部门责令限期提供采矿许可证，
明示承办与办理环节
-/
def check_411729dea105_30 : Rule :=
  ⟨"违反本条例第十九条第一款规定，未携带采矿许可证的，", false, .department, "县级以上自然资源主管部门", .order, "责令限期提供采矿许可证"⟩
theorem rule_411729dea105_30 (e : Evidence) :
    review check_411729dea105_30 e = .matched ↔ confirmed check_411729dea105_30 e :=
  matched_iff check_411729dea105_30 e
example : tests check_411729dea105_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第三十六条（节选）　属于铁路地界以外因自然因素引发的，由所在地县级以上人民政府组织相关行业主管部门进行整治；
明示承办与办理环节
-/
def check_2defe9659d0d_36 : Rule :=
  ⟨"属于铁路地界以外因自然因素引发的，", false, .government, "所在地县级以上人民政府", .operation, "组织相关行业主管部门进行整治"⟩
theorem rule_2defe9659d0d_36 (e : Evidence) :
    review check_2defe9659d0d_36 e = .matched ↔ confirmed check_2defe9659d0d_36 e :=
  matched_iff check_2defe9659d0d_36 e
example : tests check_2defe9659d0d_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第四十七条（节选）　食品小作坊登记证、小餐饮登记证、食品摊贩备案卡以及相关申请文书格式，由自治区人民政府市场监督管理部门统一规定，
明示承办与办理环节
-/
def check_a5651f64cedf_47 : Rule :=
  ⟨"食品小作坊登记证、小餐饮登记证、食品摊贩备案卡以及相关申请文书格式，", false, .department, "自治区人民政府市场监督管理部门", .decision, "统一规定"⟩
theorem rule_a5651f64cedf_47 (e : Evidence) :
    review check_a5651f64cedf_47 e = .matched ↔ confirmed check_a5651f64cedf_47 e :=
  matched_iff check_a5651f64cedf_47 e
example : tests check_a5651f64cedf_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
