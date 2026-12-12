import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第六条（节选）　12345热线工作中涉及的国家秘密、工作秘密、商业秘密和个人隐私，有关单位和相关人员应当按照法律法规和有关规定予以保密，
依指定依据办理
-/
def check_59eb8441898c_6 : Rule := ⟨.basis, "12345热线工作中涉及的国家秘密、工作秘密、商业秘密和个人隐私，有关单位和相关人员", "按照法律法规和有关规定", "予以保密"⟩
theorem rule_59eb8441898c_6 (e : Evidence) :
    review check_59eb8441898c_6 e = .complete ↔ fulfilled check_59eb8441898c_6 e :=
  complete_iff check_59eb8441898c_6 e
example : tests check_59eb8441898c_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第八条（节选）　对在12345热线工作中表现优秀或有突出贡献的单位和个人，应当依照有关规定进行表扬。
依指定依据办理
-/
def check_59eb8441898c_8 : Rule := ⟨.basis, "对在12345热线工作中表现优秀或有突出贡献的单位和个人，", "依照有关规定", "进行表扬"⟩
theorem rule_59eb8441898c_8 (e : Evidence) :
    review check_59eb8441898c_8 e = .complete ↔ fulfilled check_59eb8441898c_8 e :=
  complete_iff check_59eb8441898c_8 e
example : tests check_59eb8441898c_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第二十一条（节选）　服务对象对诉求事项服务质量和办理结果，应当如实进行评价；
如实提供
-/
def check_59eb8441898c_21 : Rule := ⟨.truthful, "服务对象对诉求事项服务质量和办理结果，", "如实", "进行评价"⟩
theorem rule_59eb8441898c_21 (e : Evidence) :
    review check_59eb8441898c_21 e = .complete ↔ fulfilled check_59eb8441898c_21 e :=
  complete_iff check_59eb8441898c_21 e
example : tests check_59eb8441898c_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第二十八条（节选）　市12345热线管理机构应当定期公布热线工作情况和承办单位办理情况，
周期办理
-/
def check_59eb8441898c_28 : Rule := ⟨.period, "市12345热线管理机构", "定期", "公布热线工作情况和承办单位办理情况"⟩
theorem rule_59eb8441898c_28 (e : Evidence) :
    review check_59eb8441898c_28 e = .complete ↔ fulfilled check_59eb8441898c_28 e :=
  complete_iff check_59eb8441898c_28 e
example : tests check_59eb8441898c_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第三十条（节选）　承办单位应当及时更新热线知识库信息，
及时办理
-/
def check_59eb8441898c_30 : Rule := ⟨.time, "承办单位", "及时", "更新热线知识库信息"⟩
theorem rule_59eb8441898c_30 (e : Evidence) :
    review check_59eb8441898c_30 e = .complete ↔ fulfilled check_59eb8441898c_30 e :=
  complete_iff check_59eb8441898c_30 e
example : tests check_59eb8441898c_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安康市化龙山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f
原文节选
第十条（节选）　各部门对属于各自监管范围内的违法行为，应当及时依法予以查处。
及时办理
-/
def check_bc198767c740_10 : Rule := ⟨.time, "各部门对属于各自监管范围内的违法行为，", "及时", "依法予以查处"⟩
theorem rule_bc198767c740_10 (e : Evidence) :
    review check_bc198767c740_10 e = .complete ↔ fulfilled check_bc198767c740_10 e :=
  complete_iff check_bc198767c740_10 e
example : tests check_bc198767c740_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安康市反餐饮浪费办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ef87b94278b
原文节选
第二十二条（节选）　接到投诉举报的部门和机关应当及时依法处理。
及时办理
-/
def check_c455d5cc0af8_22 : Rule := ⟨.time, "接到投诉举报的部门和机关", "及时", "依法处理"⟩
theorem rule_c455d5cc0af8_22 (e : Evidence) :
    review check_c455d5cc0af8_22 e = .complete ↔ fulfilled check_c455d5cc0af8_22 e :=
  complete_iff check_c455d5cc0af8_22 e
example : tests check_c455d5cc0af8_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第四十二条（节选）　地方性法规公布后，法规文本以及法规草案的说明、审议结果的报告等，应当及时在安康市人民代表大会常务委员会公报和中国人大网、陕西人大网、安康人大网以及安康日报等有关媒体上按规定刊登。
及时办理
-/
def check_3ecba978946f_42 : Rule := ⟨.time, "地方性法规公布后，法规文本以及法规草案的说明、审议结果的报告等，", "及时", "在安康市人民代表大会常务委员会公报和中国人大网、陕西人大网、安康人大网以及安康日报等有关媒体上按规定刊登"⟩
theorem rule_3ecba978946f_42 (e : Evidence) :
    review check_3ecba978946f_42 e = .complete ↔ fulfilled check_3ecba978946f_42 e :=
  complete_iff check_3ecba978946f_42 e
example : tests check_3ecba978946f_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安康市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f
原文节选
第三十六条（节选）　受理投诉和举报的有关部门应当向社会公开不文明行为投诉举报方式、受理程序和办结时限等，
社会公开
-/
def check_a08ed858e78d_36 : Rule := ⟨.publicNotice, "受理投诉和举报的有关部门", "向社会", "公开不文明行为投诉举报方式、受理程序和办结时限等"⟩
theorem rule_a08ed858e78d_36 (e : Evidence) :
    review check_a08ed858e78d_36 e = .complete ↔ fulfilled check_a08ed858e78d_36 e :=
  complete_iff check_a08ed858e78d_36 e
example : tests check_a08ed858e78d_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第二十九条（节选）　城镇污水集中处理设施运营单位或者相关污泥处理处置单位，应当依照国家标准和相关规定对污泥进行处置，
依指定依据办理
-/
def check_cd8b0bce80e4_29 : Rule := ⟨.basis, "城镇污水集中处理设施运营单位或者相关污泥处理处置单位，", "依照国家标准和相关规定", "对污泥进行处置"⟩
theorem rule_cd8b0bce80e4_29 (e : Evidence) :
    review check_cd8b0bce80e4_29 e = .complete ↔ fulfilled check_cd8b0bce80e4_29 e :=
  complete_iff check_cd8b0bce80e4_29 e
example : tests check_cd8b0bce80e4_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第三十条（节选）　农业投入品生产者、销售者、使用者应当及时回收农药、肥料等农业投入品的包装废弃物或者农用薄膜，
及时办理
-/
def check_cd8b0bce80e4_30 : Rule := ⟨.time, "农业投入品生产者、销售者、使用者", "及时", "回收农药、肥料等农业投入品的包装废弃物或者农用薄膜"⟩
theorem rule_cd8b0bce80e4_30 (e : Evidence) :
    review check_cd8b0bce80e4_30 e = .complete ↔ fulfilled check_cd8b0bce80e4_30 e :=
  complete_iff check_cd8b0bce80e4_30 e
example : tests check_cd8b0bce80e4_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
原文节选
第二十四条（节选）　发生自然灾害、环境污染等突发事件时，市、汉阴县人民政府有关行政主管部门和凤堰梯田所在地的镇人民政府、管理机构等单位应当立即启动相应的应急预案，
立即办理
-/
def check_f31e7a2909a0_24 : Rule := ⟨.time, "发生自然灾害、环境污染等突发事件时，市、汉阴县人民政府有关行政主管部门和凤堰梯田所在地的镇人民政府、管理机构等单位", "立即", "启动相应的应急预案"⟩
theorem rule_f31e7a2909a0_24 (e : Evidence) :
    review check_f31e7a2909a0_24 e = .complete ↔ fulfilled check_f31e7a2909a0_24 e :=
  complete_iff check_f31e7a2909a0_24 e
example : tests check_f31e7a2909a0_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第五十三条（节选）　对物业服务区域内违反有关治安、环保、消防、公共卫生、动物管理以及物业装饰装修和使用等法律、法规的行为，物业服务人应当及时采取合理处置措施和向有关部门报告，
及时办理
-/
def check_653562bb8a03_53 : Rule := ⟨.time, "对物业服务区域内违反有关治安、环保、消防、公共卫生、动物管理以及物业装饰装修和使用等法律、法规的行为，物业服务人", "及时", "采取合理处置措施和向有关部门报告"⟩
theorem rule_653562bb8a03_53 (e : Evidence) :
    review check_653562bb8a03_53 e = .complete ↔ fulfilled check_653562bb8a03_53 e :=
  complete_iff check_653562bb8a03_53 e
example : tests check_653562bb8a03_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第五十五条（节选）　物业服务项目负责人在到岗后应当及时告知物业所在地村（居）民委员会，
及时办理
-/
def check_653562bb8a03_55 : Rule := ⟨.time, "物业服务项目负责人在到岗后", "及时", "告知物业所在地村（居）民委员会"⟩
theorem rule_653562bb8a03_55 (e : Evidence) :
    review check_653562bb8a03_55 e = .complete ↔ fulfilled check_653562bb8a03_55 e :=
  complete_iff check_653562bb8a03_55 e
example : tests check_653562bb8a03_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第六十八条（节选）　专有部分存在安全隐患，危及公共利益或者他人合法权益的，业主应当及时对物业采取修缮以及其他消除危险的安全治理措施并承担相应的治理费用。
及时办理
-/
def check_653562bb8a03_68 : Rule := ⟨.time, "专有部分存在安全隐患，危及公共利益或者他人合法权益的，业主", "及时", "对物业采取修缮以及其他消除危险的安全治理措施并承担相应的治理费用"⟩
theorem rule_653562bb8a03_68 (e : Evidence) :
    review check_653562bb8a03_68 e = .complete ↔ fulfilled check_653562bb8a03_68 e :=
  complete_iff check_653562bb8a03_68 e
example : tests check_653562bb8a03_68 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第十一条（节选）　市、县（市、区）旅游主管部门应当会同有关部门根据本地国民经济和社会发展规划、国土空间规划、省旅游发展规划等，
会同办理
-/
def check_4bfbf97d6eb8_11 : Rule := ⟨.joint, "市、县（市、区）旅游主管部门", "会同有关部门", "根据本地国民经济和社会发展规划、国土空间规划、省旅游发展规划等"⟩
theorem rule_4bfbf97d6eb8_11 (e : Evidence) :
    review check_4bfbf97d6eb8_11 e = .complete ↔ fulfilled check_4bfbf97d6eb8_11 e :=
  complete_iff check_4bfbf97d6eb8_11 e
example : tests check_4bfbf97d6eb8_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第二十二条（节选）　旅游主管部门应当会同有关部门组织生态旅游经营者参加推介会、博览会等活动，
会同办理
-/
def check_4bfbf97d6eb8_22 : Rule := ⟨.joint, "旅游主管部门", "会同有关部门", "组织生态旅游经营者参加推介会、博览会等活动"⟩
theorem rule_4bfbf97d6eb8_22 (e : Evidence) :
    review check_4bfbf97d6eb8_22 e = .complete ↔ fulfilled check_4bfbf97d6eb8_22 e :=
  complete_iff check_4bfbf97d6eb8_22 e
example : tests check_4bfbf97d6eb8_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第三十一条（节选）　市、县（市、区）旅游主管部门应当会同有关部门建立旅游志愿服务体系，
会同办理
-/
def check_4bfbf97d6eb8_31 : Rule := ⟨.joint, "市、县（市、区）旅游主管部门", "会同有关部门", "建立旅游志愿服务体系"⟩
theorem rule_4bfbf97d6eb8_31 (e : Evidence) :
    review check_4bfbf97d6eb8_31 e = .complete ↔ fulfilled check_4bfbf97d6eb8_31 e :=
  complete_iff check_4bfbf97d6eb8_31 e
example : tests check_4bfbf97d6eb8_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第三十三条（节选）　发生旅游安全事故，旅游经营者应当及时采取必要的救助和处置措施，
及时办理
-/
def check_4bfbf97d6eb8_33 : Rule := ⟨.time, "发生旅游安全事故，旅游经营者", "及时", "采取必要的救助和处置措施"⟩
theorem rule_4bfbf97d6eb8_33 (e : Evidence) :
    review check_4bfbf97d6eb8_33 e = .complete ↔ fulfilled check_4bfbf97d6eb8_33 e :=
  complete_iff check_4bfbf97d6eb8_33 e
example : tests check_4bfbf97d6eb8_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文节选
第十一条（节选）　对普查中发现存在重大险情的红色文化遗存，应当及时开展抢救性保护和修复；
及时办理
-/
def check_279066df337a_11 : Rule := ⟨.time, "对普查中发现存在重大险情的红色文化遗存，", "及时", "开展抢救性保护和修复"⟩
theorem rule_279066df337a_11 (e : Evidence) :
    review check_279066df337a_11 e = .complete ↔ fulfilled check_279066df337a_11 e :=
  complete_iff check_279066df337a_11 e
example : tests check_279066df337a_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
