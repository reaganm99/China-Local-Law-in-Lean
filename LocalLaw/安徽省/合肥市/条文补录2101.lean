import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
原文节选
第二十五条（节选）　根据需要，可以要求有关机关、组织到会说明情况。
许可条件与完整事项
-/
def check_85032ca7f8cb_25 : Rule := ⟨.may, some "根据需要", none, .none, "要求有关机关、组织到会说明情况"⟩
theorem rule_85032ca7f8cb_25 (e : Evidence) :
    review check_85032ca7f8cb_25 e = .allowed ↔ established check_85032ca7f8cb_25 e :=
  established_iff check_85032ca7f8cb_25 e
example : tests check_85032ca7f8cb_25 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第五十五条（节选）　根据需要，可以向有关单位和个人了解情况，约谈有关单位负责人，向有关机关提出处理建议，督促解决存在的问题。
许可条件与完整事项
-/
def check_b99e924cb398_55 : Rule := ⟨.may, some "根据需要", none, .none, "向有关单位和个人了解情况，约谈有关单位负责人，向有关机关提出处理建议，督促解决存在的问题"⟩
theorem rule_b99e924cb398_55 (e : Evidence) :
    review check_b99e924cb398_55 e = .allowed ↔ established check_b99e924cb398_55 e :=
  established_iff check_b99e924cb398_55 e
example : tests check_b99e924cb398_55 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《合肥市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf2add86046
原文节选
第八条（节选）　区人民政府可以根据市级公园建设与保护专项规划，结合本辖区情况，制定具体实施措施。
许可条件与依据
-/
def check_d615cb1ded8d_8 : Rule := ⟨.may, none, some "区人民政府", .basis "根据市级公园建设与保护专项规划", "结合本辖区情况，制定具体实施措施"⟩
theorem rule_d615cb1ded8d_8 (e : Evidence) :
    review check_d615cb1ded8d_8 e = .allowed ↔ established check_d615cb1ded8d_8 e :=
  established_iff check_d615cb1ded8d_8 e
example : tests check_d615cb1ded8d_8 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《合肥市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf2add86046
原文节选
第三十二条（节选）　市、县（市）区公园主管部门可以根据实际需要，会同有关部门在公园开展联合执法。
许可条件与依据
-/
def check_d615cb1ded8d_32 : Rule := ⟨.may, none, some "市、县（市）区公园主管部门", .basis "根据实际需要", "会同有关部门在公园开展联合执法"⟩
theorem rule_d615cb1ded8d_32 (e : Evidence) :
    review check_d615cb1ded8d_32 e = .allowed ↔ established check_d615cb1ded8d_32 e :=
  established_iff check_d615cb1ded8d_32 e
example : tests check_d615cb1ded8d_32 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文节选
第二十条（节选）　用人单位与劳动者协商一致，可以延长劳动合同期限；
许可条件与完整事项
-/
def check_6b6e6808be09_20 : Rule := ⟨.may, some "用人单位与劳动者协商一致", none, .none, "延长劳动合同期限"⟩
theorem rule_6b6e6808be09_20 (e : Evidence) :
    review check_6b6e6808be09_20 e = .allowed ↔ established check_6b6e6808be09_20 e :=
  established_iff check_6b6e6808be09_20 e
example : tests check_6b6e6808be09_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《合肥市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975219a72e29b3
原文节选
第八条（节选）　根据工作需要，可以在网格内向下延伸划分微网格。
许可条件与完整事项
-/
def check_82f0cc302c97_8 : Rule := ⟨.may, some "根据工作需要", none, .none, "在网格内向下延伸划分微网格"⟩
theorem rule_82f0cc302c97_8 (e : Evidence) :
    review check_82f0cc302c97_8 e = .allowed ↔ established check_82f0cc302c97_8 e :=
  established_iff check_82f0cc302c97_8 e
example : tests check_82f0cc302c97_8 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第三十三条（节选）　用户对结算水表计量有异议的，可以向城市供水单位提出校验申请，城市供水单位自收到申请十日内，提请法定计量检定机构校验。
许可条件与完整事项
-/
def check_26073ceee461_33 : Rule := ⟨.may, some "用户对结算水表计量有异议的", none, .none, "向城市供水单位提出校验申请，城市供水单位自收到申请十日内，提请法定计量检定机构校验"⟩
theorem rule_26073ceee461_33 (e : Evidence) :
    review check_26073ceee461_33 e = .allowed ↔ established check_26073ceee461_33 e :=
  established_iff check_26073ceee461_33 e
example : tests check_26073ceee461_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第二十九条（节选）　市、县（市）自然资源和规划部门可以结合城市更新片区策划和项目实施需要，对国土空间详细规划进行评估，依法对国土空间详细规划进行动态维护和修改。
许可条件与依据
-/
def check_efbf6f3cbffc_29 : Rule := ⟨.may, none, some "市、县（市）自然资源和规划部门", .basis "结合城市更新片区策划和项目实施需要", "对国土空间详细规划进行评估，依法对国土空间详细规划进行动态维护和修改"⟩
theorem rule_efbf6f3cbffc_29 (e : Evidence) :
    review check_efbf6f3cbffc_29 e = .allowed ↔ established check_efbf6f3cbffc_29 e :=
  established_iff check_efbf6f3cbffc_29 e
example : tests check_efbf6f3cbffc_29 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第三十一条（节选）　市、县（市）区自然资源和规划部门可以结合城市更新需求依法设置混合功能用地，推进土地混合开发利用。
许可条件与完整事项
-/
def check_efbf6f3cbffc_31 : Rule := ⟨.may, none, some "市、县（市）区自然资源和规划部门", .none, "结合城市更新需求依法设置混合功能用地，推进土地混合开发利用"⟩
theorem rule_efbf6f3cbffc_31 (e : Evidence) :
    review check_efbf6f3cbffc_31 e = .allowed ↔ established check_efbf6f3cbffc_31 e :=
  established_iff check_efbf6f3cbffc_31 e
example : tests check_efbf6f3cbffc_31 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第二十七条（节选）　在政府定价范围内，城市轨道交通建设运营单位可以自行发行次票、日票、纪念车票等车票。
许可条件与完整事项
-/
def check_e1d4b77b5a38_27 : Rule := ⟨.may, some "在政府定价范围内", some "城市轨道交通建设运营单位", .none, "自行发行次票、日票、纪念车票等车票"⟩
theorem rule_e1d4b77b5a38_27 (e : Evidence) :
    review check_e1d4b77b5a38_27 e = .allowed ↔ established check_e1d4b77b5a38_27 e :=
  established_iff check_e1d4b77b5a38_27 e
example : tests check_e1d4b77b5a38_27 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《合肥市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127deee671dc0
原文节选
第十一条（节选）　工会劳动法律监督委员会、工会劳动法律监督小组可以聘请有关行政部门人员、社会人士参加。
许可条件与完整事项
-/
def check_d12ec12d1618_11 : Rule := ⟨.may, none, some "工会劳动法律监督委员会、工会劳动法律监督小组", .none, "聘请有关行政部门人员、社会人士参加"⟩
theorem rule_d12ec12d1618_11 (e : Evidence) :
    review check_d12ec12d1618_11 e = .allowed ↔ established check_d12ec12d1618_11 e :=
  established_iff check_d12ec12d1618_11 e
example : tests check_d12ec12d1618_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《合肥市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1
原文节选
第二十八条（节选）　志愿服务组织可以通过接受社会捐赠、资助等形式，筹集开展志愿服务活动的经费。
许可条件与方式
-/
def check_badc40058ed6_28 : Rule := ⟨.may, none, some "志愿服务组织", .method "通过接受社会捐赠、资助等形式", "筹集开展志愿服务活动的经费"⟩
theorem rule_badc40058ed6_28 (e : Evidence) :
    review check_badc40058ed6_28 e = .allowed ↔ established check_badc40058ed6_28 e :=
  established_iff check_badc40058ed6_28 e
example : tests check_badc40058ed6_28 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《合肥市控制义务教育阶段学生非正常辍学的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd21cb412ac
原文节选
第七条（节选）　居民委员会、村民委员会可以在不与法律、法规相抵触的范围内制定公约、守则，协助做好控制学生非正常辍学工作。
许可条件与完整事项
-/
def check_0ae5cfdd4786_7 : Rule := ⟨.may, none, some "居民委员会、村民委员会", .none, "在不与法律、法规相抵触的范围内制定公约、守则，协助做好控制学生非正常辍学工作"⟩
theorem rule_0ae5cfdd4786_7 (e : Evidence) :
    review check_0ae5cfdd4786_7 e = .allowed ↔ established check_0ae5cfdd4786_7 e :=
  established_iff check_0ae5cfdd4786_7 e
example : tests check_0ae5cfdd4786_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文节选
第二十一条（节选）　在紧急防汛抢险期间，防汛指挥机构可以根据防汛抗洪的需要，依法决定采取开挖河堤、河坝分流洪水等必要的应急措施，并在防汛抢险结束后及时处置。
许可条件与依据
-/
def check_537a7c9d3a5a_21 : Rule := ⟨.may, some "在紧急防汛抢险期间", some "防汛指挥机构", .basis "根据防汛抗洪的需要", "依法决定采取开挖河堤、河坝分流洪水等必要的应急措施，并在防汛抢险结束后及时处置"⟩
theorem rule_537a7c9d3a5a_21 (e : Evidence) :
    review check_537a7c9d3a5a_21 e = .allowed ↔ established check_537a7c9d3a5a_21 e :=
  established_iff check_537a7c9d3a5a_21 e
example : tests check_537a7c9d3a5a_21 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文节选
第三十五条（节选）　市、县（市）区人大常委会、乡镇人大主席团可以根据工作需要，依法组织人大代表对河长制执行情况进行监督。
许可条件与依据
-/
def check_537a7c9d3a5a_35 : Rule := ⟨.may, none, some "市、县（市）区人大常委会、乡镇人大主席团", .basis "根据工作需要", "依法组织人大代表对河长制执行情况进行监督"⟩
theorem rule_537a7c9d3a5a_35 (e : Evidence) :
    review check_537a7c9d3a5a_35 e = .allowed ↔ established check_537a7c9d3a5a_35 e :=
  established_iff check_537a7c9d3a5a_35 e
example : tests check_537a7c9d3a5a_35 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文节选
第十四条（节选）　市、县（市）人民政府可以通过购买服务的方式，向符合条件的企业购买燃气应急储备服务。
许可条件与方式
-/
def check_4025f028eb97_14 : Rule := ⟨.may, none, some "市、县（市）人民政府", .method "通过购买服务的方式", "向符合条件的企业购买燃气应急储备服务"⟩
theorem rule_4025f028eb97_14 (e : Evidence) :
    review check_4025f028eb97_14 e = .allowed ↔ established check_4025f028eb97_14 e :=
  established_iff check_4025f028eb97_14 e
example : tests check_4025f028eb97_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
