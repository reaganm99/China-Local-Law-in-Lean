import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《郑州市不动产登记服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f018210f19a222918
原文节选
第十七条（节选）　不动产权属证书或者不动产登记证明污损、破损或者共有的不动产权属证书持证方式变化的，当事人可以向不动产登记机构申请换发。
条件许可行为
-/
def check_6aed884532a2_17 : Rule := ⟨.may, some "不动产权属证书或者不动产登记证明污损、破损或者共有的不动产权属证书持证方式变化的", some "当事人", "向不动产登记机构申请换发"⟩
theorem rule_6aed884532a2_17 (x : Request) :
    basis check_6aed884532a2_17 x = .allowed ↔ established check_6aed884532a2_17 x :=
  basis_iff check_6aed884532a2_17 x
example : tests check_6aed884532a2_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市不动产登记服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f018210f19a222918
原文节选
第二十五条（节选）　不动产登记机构可以依法通过购买不动产登记责任保险等方式加强不动产登记风险防范。
主体许可行为
-/
def check_6aed884532a2_25 : Rule := ⟨.may, none, some "不动产登记机构", "依法通过购买不动产登记责任保险等方式加强不动产登记风险防范"⟩
theorem rule_6aed884532a2_25 (x : Request) :
    basis check_6aed884532a2_25 x = .allowed ↔ established check_6aed884532a2_25 x :=
  basis_iff check_6aed884532a2_25 x
example : tests check_6aed884532a2_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858131e49b0a11
原文节选
第十九条（节选）　举办单位申请年度内在同一场馆举行同等规模、相同内容的多场次会展活动的，相关部门可以按照规定采取一次许可的方式办理。
条件许可行为
-/
def check_a8758115b564_19 : Rule := ⟨.may, some "举办单位申请年度内在同一场馆举行同等规模、相同内容的多场次会展活动的", some "相关部门", "按照规定采取一次许可的方式办理"⟩
theorem rule_a8758115b564_19 (x : Request) :
    basis check_a8758115b564_19 x = .allowed ↔ established check_a8758115b564_19 x :=
  basis_iff check_a8758115b564_19 x
example : tests check_a8758115b564_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第二十三条（节选）　实行错时停车的，可以提供有偿停车服务。
条件许可行为
-/
def check_35b11c7e1a24_23 : Rule := ⟨.may, some "实行错时停车的", none, "提供有偿停车服务"⟩
theorem rule_35b11c7e1a24_23 (x : Request) :
    basis check_35b11c7e1a24_23 x = .allowed ↔ established check_35b11c7e1a24_23 x :=
  basis_iff check_35b11c7e1a24_23 x
example : tests check_35b11c7e1a24_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文节选
第二十七条（节选）　民主理财组织在监督中发现有违反财经纪律和财务制度的，有权要求调查处理。
条件权利行使
-/
def check_ca8aee5d1914_27 : Rule := ⟨.right, some "民主理财组织在监督中发现有违反财经纪律和财务制度的", none, "要求调查处理"⟩
theorem rule_ca8aee5d1914_27 (x : Request) :
    basis check_ca8aee5d1914_27 x = .entitled ↔ established check_ca8aee5d1914_27 x :=
  basis_iff check_ca8aee5d1914_27 x
example : tests check_ca8aee5d1914_27 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文节选
第三十七条（节选）　当事人对乡（镇）人民政府和农业行政管理部门的行政处罚决定不服的，可以依法申请复议或提起行政诉讼。
条件许可行为
-/
def check_ca8aee5d1914_37 : Rule := ⟨.may, some "当事人对乡（镇）人民政府和农业行政管理部门的行政处罚决定不服的", none, "依法申请复议或提起行政诉讼"⟩
theorem rule_ca8aee5d1914_37 (x : Request) :
    basis check_ca8aee5d1914_37 x = .allowed ↔ established check_ca8aee5d1914_37 x :=
  basis_iff check_ca8aee5d1914_37 x
example : tests check_ca8aee5d1914_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文节选
第二十条（节选）　用人单位与劳动者可以协商采取非全日制用工形式用工。
主体许可行为
-/
def check_2dff372d98cb_20 : Rule := ⟨.may, none, some "用人单位与劳动者", "协商采取非全日制用工形式用工"⟩
theorem rule_2dff372d98cb_20 (x : Request) :
    basis check_2dff372d98cb_20 x = .allowed ↔ established check_2dff372d98cb_20 x :=
  basis_iff check_2dff372d98cb_20 x
example : tests check_2dff372d98cb_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文节选
第四十条（节选）　不愿调解、调解不成或者达成调解协议后不履行的，可以依法向有管辖权的劳动人事争议仲裁委员会申请仲裁；
条件许可行为
-/
def check_2dff372d98cb_40 : Rule := ⟨.may, some "不愿调解、调解不成或者达成调解协议后不履行的", none, "依法向有管辖权的劳动人事争议仲裁委员会申请仲裁"⟩
theorem rule_2dff372d98cb_40 (x : Request) :
    basis check_2dff372d98cb_40 x = .allowed ↔ established check_2dff372d98cb_40 x :=
  basis_iff check_2dff372d98cb_40 x
example : tests check_2dff372d98cb_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第三十四条（节选）　对涉及利益关系重大调整或者存在较大分歧意见的，可以对地方性法规案进行隔次审议。
条件许可行为
-/
def check_c00845561029_34 : Rule := ⟨.may, some "对涉及利益关系重大调整或者存在较大分歧意见的", none, "对地方性法规案进行隔次审议"⟩
theorem rule_c00845561029_34 (x : Request) :
    basis check_c00845561029_34 x = .allowed ↔ established check_c00845561029_34 x :=
  basis_iff check_c00845561029_34 x
example : tests check_c00845561029_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第六十条（节选）　常务委员会可以选取高等院校、科研机构等建立立法协作基地。
主体许可行为
-/
def check_c00845561029_60 : Rule := ⟨.may, none, some "常务委员会", "选取高等院校、科研机构等建立立法协作基地"⟩
theorem rule_c00845561029_60 (x : Request) :
    basis check_c00845561029_60 x = .allowed ↔ established check_c00845561029_60 x :=
  basis_iff check_c00845561029_60 x
example : tests check_c00845561029_60 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第二十七条（节选）　建设工程因安全、保密、环保、卫生、交通等原因需要与其他建设工程保持一定距离的，可以独立选址。
条件许可行为
-/
def check_61601bbe5521_27 : Rule := ⟨.may, some "建设工程因安全、保密、环保、卫生、交通等原因需要与其他建设工程保持一定距离的", none, "独立选址"⟩
theorem rule_61601bbe5521_27 (x : Request) :
    basis check_61601bbe5521_27 x = .allowed ↔ established check_61601bbe5521_27 x :=
  basis_iff check_61601bbe5521_27 x
example : tests check_61601bbe5521_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第六十九条（节选）　县（市）、上街区城乡规划主管部门违反城乡规划法律、法规规定作出行政许可的，市城乡规划主管部门有权责令其撤销或者直接撤销该行政许可。
条件权利行使
-/
def check_61601bbe5521_69 : Rule := ⟨.right, some "县（市）、上街区城乡规划主管部门违反城乡规划法律、法规规定作出行政许可的", some "市城乡规划主管部门", "责令其撤销或者直接撤销该行政许可"⟩
theorem rule_61601bbe5521_69 (x : Request) :
    basis check_61601bbe5521_69 x = .entitled ↔ established check_61601bbe5521_69 x :=
  basis_iff check_61601bbe5521_69 x
example : tests check_61601bbe5521_69 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第七十一条（节选）　公民、法人或其他组织有权向城乡规划主管部门或者其他有关部门举报或者控告违反城乡规划管理的行为；
主体权利行使
-/
def check_61601bbe5521_71 : Rule := ⟨.right, none, some "公民、法人或其他组织", "向城乡规划主管部门或者其他有关部门举报或者控告违反城乡规划管理的行为"⟩
theorem rule_61601bbe5521_71 (x : Request) :
    basis check_61601bbe5521_71 x = .entitled ↔ established check_61601bbe5521_71 x :=
  basis_iff check_61601bbe5521_71 x
example : tests check_61601bbe5521_71 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第七十五条（节选）　逾期不改正的，可以组织拆除。
条件许可行为
-/
def check_61601bbe5521_75 : Rule := ⟨.may, some "逾期不改正的", none, "组织拆除"⟩
theorem rule_61601bbe5521_75 (x : Request) :
    basis check_61601bbe5521_75 x = .allowed ↔ established check_61601bbe5521_75 x :=
  basis_iff check_61601bbe5521_75 x
example : tests check_61601bbe5521_75 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第三十八条（节选）　对注册水表准确度有异议的，可以向法定计量检定机构申请检定。
条件许可行为
-/
def check_9ce0e58db64b_38 : Rule := ⟨.may, some "对注册水表准确度有异议的", none, "向法定计量检定机构申请检定"⟩
theorem rule_9ce0e58db64b_38 (x : Request) :
    basis check_9ce0e58db64b_38 x = .allowed ↔ established check_9ce0e58db64b_38 x :=
  basis_iff check_9ce0e58db64b_38 x
example : tests check_9ce0e58db64b_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第四十九条（节选）　当事人对房产管理部门所作的具体行政行为不服的，可以依法申请复议或者向人民法院提起诉讼。
条件许可行为
-/
def check_412aa4014a8c_49 : Rule := ⟨.may, some "当事人对房产管理部门所作的具体行政行为不服的", none, "依法申请复议或者向人民法院提起诉讼"⟩
theorem rule_412aa4014a8c_49 (x : Request) :
    basis check_412aa4014a8c_49 x = .allowed ↔ established check_412aa4014a8c_49 x :=
  basis_iff check_412aa4014a8c_49 x
example : tests check_412aa4014a8c_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第四十九条（节选）　当事人因房地产转让、抵押、拍卖发生争议的，可以通过协商解决；
条件许可行为
-/
def check_1f60d6f30c91_49 : Rule := ⟨.may, some "当事人因房地产转让、抵押、拍卖发生争议的", none, "通过协商解决"⟩
theorem rule_1f60d6f30c91_49 (x : Request) :
    basis check_1f60d6f30c91_49 x = .allowed ↔ established check_1f60d6f30c91_49 x :=
  basis_iff check_1f60d6f30c91_49 x
example : tests check_1f60d6f30c91_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第五十条（节选）　当事人对房地产市场行政主管部门的具体行政行为不服的，可以依法申请复议或提起诉讼。
条件许可行为
-/
def check_1f60d6f30c91_50 : Rule := ⟨.may, some "当事人对房地产市场行政主管部门的具体行政行为不服的", none, "依法申请复议或提起诉讼"⟩
theorem rule_1f60d6f30c91_50 (x : Request) :
    basis check_1f60d6f30c91_50 x = .allowed ↔ established check_1f60d6f30c91_50 x :=
  basis_iff check_1f60d6f30c91_50 x
example : tests check_1f60d6f30c91_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第十八条（节选）　当事人可以依照约定向房地产行政主管部门申请办理预告登记。
主体许可行为
-/
def check_5ff23682b654_18 : Rule := ⟨.may, none, some "当事人", "依照约定向房地产行政主管部门申请办理预告登记"⟩
theorem rule_5ff23682b654_18 (x : Request) :
    basis check_5ff23682b654_18 x = .allowed ↔ established check_5ff23682b654_18 x :=
  basis_iff check_5ff23682b654_18 x
example : tests check_5ff23682b654_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第十四条（节选）　公民、法人和其他组织发现各级人民政府及生态环境主管部门或者其他有关部门、机构不依法履行大气环境监督管理职责的，有权向其上级机关或者监察机关举报。
条件权利行使
-/
def check_9879d3c21ec6_14 : Rule := ⟨.right, some "公民、法人和其他组织发现各级人民政府及生态环境主管部门或者其他有关部门、机构不依法履行大气环境监督管理职责的", none, "向其上级机关或者监察机关举报"⟩
theorem rule_9879d3c21ec6_14 (x : Request) :
    basis check_9879d3c21ec6_14 x = .entitled ↔ established check_9879d3c21ec6_14 x :=
  basis_iff check_9879d3c21ec6_14 x
example : tests check_9879d3c21ec6_14 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第三十二条（节选）　生态环境主管部门可以在机动车集中停放地、维修地和重型汽车使用地对在用机动车的大气污染物排放状况、排放控制系统运行情况进行监督抽测。
主体许可行为
-/
def check_9879d3c21ec6_32 : Rule := ⟨.may, none, some "生态环境主管部门", "在机动车集中停放地、维修地和重型汽车使用地对在用机动车的大气污染物排放状况、排放控制系统运行情况进行监督抽测"⟩
theorem rule_9879d3c21ec6_32 (x : Request) :
    basis check_9879d3c21ec6_32 x = .allowed ↔ established check_9879d3c21ec6_32 x :=
  basis_iff check_9879d3c21ec6_32 x
example : tests check_9879d3c21ec6_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018382124f184fc3
原文节选
第十三条（节选）　市、县（市）、区人民政府可以通过设立、指定或者购买服务等途径和方式确定家庭教育指导机构。
主体许可行为
-/
def check_b447e5185fd3_13 : Rule := ⟨.may, none, some "市、县（市）、区人民政府", "通过设立、指定或者购买服务等途径和方式确定家庭教育指导机构"⟩
theorem rule_b447e5185fd3_13 (x : Request) :
    basis check_b447e5185fd3_13 x = .allowed ↔ established check_b447e5185fd3_13 x :=
  basis_iff check_b447e5185fd3_13 x
example : tests check_b447e5185fd3_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
原文节选
第十三条（节选）　企业、事业单位违反保护女职工特殊利益法律、法规的，工会及其女职工组织有权要求予以纠正。
条件权利行使
-/
def check_f4fa7755f77a_13 : Rule := ⟨.right, some "企业、事业单位违反保护女职工特殊利益法律、法规的", some "工会及其女职工组织", "要求予以纠正"⟩
theorem rule_f4fa7755f77a_13 (x : Request) :
    basis check_f4fa7755f77a_13 x = .entitled ↔ established check_f4fa7755f77a_13 x :=
  basis_iff check_f4fa7755f77a_13 x
example : tests check_f4fa7755f77a_13 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第五十一条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或者向人民法院起诉。
条件许可行为
-/
def check_ab3eb89e0c19_51 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或者向人民法院起诉"⟩
theorem rule_ab3eb89e0c19_51 (x : Request) :
    basis check_ab3eb89e0c19_51 x = .allowed ↔ established check_ab3eb89e0c19_51 x :=
  basis_iff check_ab3eb89e0c19_51 x
example : tests check_ab3eb89e0c19_51 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第五十八条（节选）　在市政工程设施范围内的违法建筑物、构筑物在限期内不自行拆除的，市、区城市管理行政执法机关可以强行拆除；
条件许可行为
-/
def check_dacd27a390c5_58 : Rule := ⟨.may, some "在市政工程设施范围内的违法建筑物、构筑物在限期内不自行拆除的", some "市、区城市管理行政执法机关", "强行拆除"⟩
theorem rule_dacd27a390c5_58 (x : Request) :
    basis check_dacd27a390c5_58 x = .allowed ↔ established check_dacd27a390c5_58 x :=
  basis_iff check_dacd27a390c5_58 x
example : tests check_dacd27a390c5_58 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第六十条（节选）　公民、法人或者其他组织不服市政行政主管部门或者城市管理行政执法机关所作的具体行政行为的，可以依法申请复议或者向人民法院提起诉讼。
条件许可行为
-/
def check_dacd27a390c5_60 : Rule := ⟨.may, some "公民、法人或者其他组织不服市政行政主管部门或者城市管理行政执法机关所作的具体行政行为的", none, "依法申请复议或者向人民法院提起诉讼"⟩
theorem rule_dacd27a390c5_60 (x : Request) :
    basis check_dacd27a390c5_60 x = .allowed ↔ established check_dacd27a390c5_60 x :=
  basis_iff check_dacd27a390c5_60 x
example : tests check_dacd27a390c5_60 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第二十四条（节选）　对房屋安全鉴定报告有异议的，可以委托重新鉴定。
条件许可行为
-/
def check_46296775661d_24 : Rule := ⟨.may, some "对房屋安全鉴定报告有异议的", none, "委托重新鉴定"⟩
theorem rule_46296775661d_24 (x : Request) :
    basis check_46296775661d_24 x = .allowed ↔ established check_46296775661d_24 x :=
  basis_iff check_46296775661d_24 x
example : tests check_46296775661d_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f13917d6
原文节选
第十七条（节选）　教育督导机构可以划分督导责任区。
主体许可行为
-/
def check_e4da6c259e93_17 : Rule := ⟨.may, none, some "教育督导机构", "划分督导责任区"⟩
theorem rule_e4da6c259e93_17 (x : Request) :
    basis check_e4da6c259e93_17 x = .allowed ↔ established check_e4da6c259e93_17 x :=
  basis_iff check_e4da6c259e93_17 x
example : tests check_e4da6c259e93_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第四十二条（节选）　情节严重、影响恶劣的，可以依法予以公开曝光。
条件许可行为
-/
def check_e743afd45c70_42 : Rule := ⟨.may, some "情节严重、影响恶劣的", none, "依法予以公开曝光"⟩
theorem rule_e743afd45c70_42 (x : Request) :
    basis check_e743afd45c70_42 x = .allowed ↔ established check_e743afd45c70_42 x :=
  basis_iff check_e743afd45c70_42 x
example : tests check_e743afd45c70_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文节选
第十条（节选）　一类汽车维修企业可以从事机动车大修、总成修理和机动车维护、小修及专项修理；
主体许可行为
-/
def check_cb80a7714523_10 : Rule := ⟨.may, none, some "一类汽车维修企业", "从事机动车大修、总成修理和机动车维护、小修及专项修理"⟩
theorem rule_cb80a7714523_10 (x : Request) :
    basis check_cb80a7714523_10 x = .allowed ↔ established check_cb80a7714523_10 x :=
  basis_iff check_cb80a7714523_10 x
example : tests check_cb80a7714523_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文节选
第三十二条（节选）　机动车托修、承修双方因维修质量或者履行维修合同发生争议时，当事人可以协商解决；
条件许可行为
-/
def check_cb80a7714523_32 : Rule := ⟨.may, some "机动车托修、承修双方因维修质量或者履行维修合同发生争议时", some "当事人", "协商解决"⟩
theorem rule_cb80a7714523_32 (x : Request) :
    basis check_cb80a7714523_32 x = .allowed ↔ established check_cb80a7714523_32 x :=
  basis_iff check_cb80a7714523_32 x
example : tests check_cb80a7714523_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文节选
第八条（节选）　有条件的村民委员会可以利用荒山、瘠地、沙丘地建设公益性公墓。
主体许可行为
-/
def check_4793a41b5594_8 : Rule := ⟨.may, none, some "有条件的村民委员会", "利用荒山、瘠地、沙丘地建设公益性公墓"⟩
theorem rule_4793a41b5594_8 (x : Request) :
    basis check_4793a41b5594_8 x = .allowed ↔ established check_4793a41b5594_8 x :=
  basis_iff check_4793a41b5594_8 x
example : tests check_4793a41b5594_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文节选
第十六条（节选）　超过三个月不领取的，可以自行处理。
条件许可行为
-/
def check_4793a41b5594_16 : Rule := ⟨.may, some "超过三个月不领取的", none, "自行处理"⟩
theorem rule_4793a41b5594_16 (x : Request) :
    basis check_4793a41b5594_16 x = .allowed ↔ established check_4793a41b5594_16 x :=
  basis_iff check_4793a41b5594_16 x
example : tests check_4793a41b5594_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文节选
第十八条（节选）　任何单位和个人有权向民政部门举报。
主体权利行使
-/
def check_4793a41b5594_18 : Rule := ⟨.right, none, some "任何单位和个人", "向民政部门举报"⟩
theorem rule_4793a41b5594_18 (x : Request) :
    basis check_4793a41b5594_18 x = .entitled ↔ established check_4793a41b5594_18 x :=
  basis_iff check_4793a41b5594_18 x
example : tests check_4793a41b5594_18 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1a958a149a5
原文节选
第四条（节选）　消防救援机构可以依法委托符合条件的组织实施行政处罚。
主体许可行为
-/
def check_7c90de807578_4 : Rule := ⟨.may, none, some "消防救援机构", "依法委托符合条件的组织实施行政处罚"⟩
theorem rule_7c90de807578_4 (x : Request) :
    basis check_7c90de807578_4 x = .allowed ↔ established check_7c90de807578_4 x :=
  basis_iff check_7c90de807578_4 x
example : tests check_7c90de807578_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1a958a149a5
原文节选
第十五条（节选）　保修期满后，可以按照规定在专项维修资金中列支。
条件许可行为
-/
def check_7c90de807578_15 : Rule := ⟨.may, some "保修期满后", none, "按照规定在专项维修资金中列支"⟩
theorem rule_7c90de807578_15 (x : Request) :
    basis check_7c90de807578_15 x = .allowed ↔ established check_7c90de807578_15 x :=
  basis_iff check_7c90de807578_15 x
example : tests check_7c90de807578_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第九条（节选）　勘查项目所在地的矿产资源主管部门有权对探矿权人的勘查活动是否与批准机关核定的勘查内容一致进行监督检查。
主体权利行使
-/
def check_6360480652f7_9 : Rule := ⟨.right, none, some "勘查项目所在地的矿产资源主管部门", "对探矿权人的勘查活动是否与批准机关核定的勘查内容一致进行监督检查"⟩
theorem rule_6360480652f7_9 (x : Request) :
    basis check_6360480652f7_9 x = .entitled ↔ established check_6360480652f7_9 x :=
  basis_iff check_6360480652f7_9 x
example : tests check_6360480652f7_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
