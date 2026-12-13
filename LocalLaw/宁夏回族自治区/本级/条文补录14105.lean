import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《宁夏回族自治区刑事被害人困难救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf07d19d1
原文节选
第十三条（节选）　审计部门应当每年度对刑事被害人困难救助资金的拨付、发放情况进行审计。
逐年办理
-/
def check_9a9de5683408_13 : Rule := ⟨.period, "审计部门", "每年", "度对刑事被害人困难救助资金的拨付、发放情况进行审计"⟩
theorem rule_9a9de5683408_13 (e : Evidence) :
    review check_9a9de5683408_13 e = .complete ↔ fulfilled check_9a9de5683408_13 e :=
  complete_iff check_9a9de5683408_13 e
example : tests check_9a9de5683408_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第十六条（节选）　生态环境主管部门发现土壤污染重点监管单位监测数据异常，应当及时进行调查。
及时办理
-/
def check_92d345c53998_16 : Rule := ⟨.time, "生态环境主管部门发现土壤污染重点监管单位监测数据异常，", "及时", "进行调查"⟩
theorem rule_92d345c53998_16 (e : Evidence) :
    review check_92d345c53998_16 e = .complete ↔ fulfilled check_92d345c53998_16 e :=
  complete_iff check_92d345c53998_16 e
example : tests check_92d345c53998_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第四十二条（节选）　对暂不开发利用或者现阶段不具备修复条件的污染地块，所在地生态环境主管部门应当会同自然资源、住房城乡建设等主管部门组织划定管控区域、设立标识、发布公告，
会同办理
-/
def check_92d345c53998_42 : Rule := ⟨.joint, "对暂不开发利用或者现阶段不具备修复条件的污染地块，所在地生态环境主管部门", "会同自然资源、住房城乡建设等主管部门", "组织划定管控区域、设立标识、发布公告"⟩
theorem rule_92d345c53998_42 (e : Evidence) :
    review check_92d345c53998_42 e = .complete ↔ fulfilled check_92d345c53998_42 e :=
  complete_iff check_92d345c53998_42 e
example : tests check_92d345c53998_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第二十四条（节选）　带班负责人应当及时掌握现场安全生产情况，
及时办理
-/
def check_8f7023be3ad0_24 : Rule := ⟨.time, "带班负责人", "及时", "掌握现场安全生产情况"⟩
theorem rule_8f7023be3ad0_24 (e : Evidence) :
    review check_8f7023be3ad0_24 e = .complete ↔ fulfilled check_8f7023be3ad0_24 e :=
  complete_iff check_8f7023be3ad0_24 e
example : tests check_8f7023be3ad0_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d0897863d7
原文节选
第二十条（节选）　未成年人的父母或者其他监护人、共同生活的其他成年家庭成员、临时照护人、代为照护的被委托人，发现未成年人身心健康受到侵害、疑似受到侵害或者其他合法权益受到侵犯，应当及时了解情况并采取保护措施，
及时办理
-/
def check_8c3e7e9b926d_20 : Rule := ⟨.time, "未成年人的父母或者其他监护人、共同生活的其他成年家庭成员、临时照护人、代为照护的被委托人，发现未成年人身心健康受到侵害、疑似受到侵害或者其他合法权益受到侵犯，", "及时", "了解情况并采取保护措施"⟩
theorem rule_8c3e7e9b926d_20 (e : Evidence) :
    review check_8c3e7e9b926d_20 e = .complete ↔ fulfilled check_8c3e7e9b926d_20 e :=
  complete_iff check_8c3e7e9b926d_20 e
example : tests check_8c3e7e9b926d_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第二十九条（节选）　取得作业证书的特种作业人员，必须定期接受复审。
周期办理
-/
def check_0e915245e41b_29 : Rule := ⟨.period, "取得作业证书的特种作业人员，", "定期", "接受复审"⟩
theorem rule_0e915245e41b_29 (e : Evidence) :
    review check_0e915245e41b_29 e = .complete ↔ fulfilled check_0e915245e41b_29 e :=
  complete_iff check_0e915245e41b_29 e
example : tests check_0e915245e41b_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第五十四条（节选）　发现求助人、信息发布人通过虚构、隐瞒事实等方式骗取救助或者挪用捐助资金，应当及时终止服务，
及时办理
-/
def check_7d1cdf90eea6_54 : Rule := ⟨.time, "发现求助人、信息发布人通过虚构、隐瞒事实等方式骗取救助或者挪用捐助资金，", "及时", "终止服务"⟩
theorem rule_7d1cdf90eea6_54 (e : Evidence) :
    review check_7d1cdf90eea6_54 e = .complete ↔ fulfilled check_7d1cdf90eea6_54 e :=
  complete_iff check_7d1cdf90eea6_54 e
example : tests check_7d1cdf90eea6_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第二十八条（节选）　民族事务、市场监督管理部门在清真食品管理监督工作中，发现专门从事清真食品生产、经营的企业和个体工商户有违反相关法律、法规行为的，应当及时向同级有关主管部门通报，
及时办理
-/
def check_90ce0cc03161_28 : Rule := ⟨.time, "民族事务、市场监督管理部门在清真食品管理监督工作中，发现专门从事清真食品生产、经营的企业和个体工商户有违反相关法律、法规行为的，", "及时", "向同级有关主管部门通报"⟩
theorem rule_90ce0cc03161_28 (e : Evidence) :
    review check_90ce0cc03161_28 e = .complete ↔ fulfilled check_90ce0cc03161_28 e :=
  complete_iff check_90ce0cc03161_28 e
example : tests check_90ce0cc03161_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第四十九条（节选）　县级以上人民政府及相关部门接到污染环境和破坏生态行为的举报，应当及时调查处理，
及时办理
-/
def check_9caedf8acae3_49 : Rule := ⟨.time, "县级以上人民政府及相关部门接到污染环境和破坏生态行为的举报，", "及时", "调查处理"⟩
theorem rule_9caedf8acae3_49 (e : Evidence) :
    review check_9caedf8acae3_49 e = .complete ↔ fulfilled check_9caedf8acae3_49 e :=
  complete_iff check_9caedf8acae3_49 e
example : tests check_9caedf8acae3_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第七条（节选）　确定为第三级以上的，应当每年至少进行一次系统安全等级测评；
逐年办理
-/
def check_9eda0f7342eb_7 : Rule := ⟨.period, "确定为第三级以上的，", "每年", "至少进行一次系统安全等级测评"⟩
theorem rule_9eda0f7342eb_7 (e : Evidence) :
    review check_9eda0f7342eb_7 e = .complete ↔ fulfilled check_9eda0f7342eb_7 e :=
  complete_iff check_9eda0f7342eb_7 e
example : tests check_9eda0f7342eb_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第六十一条（节选）　清理时应当按照道路施工作业的规定实行安全控制。
依指定依据办理
-/
def check_50e39f718b2e_61 : Rule := ⟨.basis, "清理时", "按照道路施工作业的规定", "实行安全控制"⟩
theorem rule_50e39f718b2e_61 (e : Evidence) :
    review check_50e39f718b2e_61 e = .complete ↔ fulfilled check_50e39f718b2e_61 e :=
  complete_iff check_50e39f718b2e_61 e
example : tests check_50e39f718b2e_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第三十九条（节选）　邮政企业、快递企业应当及时提供相关工作数据。
及时办理
-/
def check_4014c059d9c5_39 : Rule := ⟨.time, "邮政企业、快递企业", "及时", "提供相关工作数据"⟩
theorem rule_4014c059d9c5_39 (e : Evidence) :
    review check_4014c059d9c5_39 e = .complete ↔ fulfilled check_4014c059d9c5_39 e :=
  complete_iff check_4014c059d9c5_39 e
example : tests check_4014c059d9c5_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第三十二条（节选）　广播、电视、报刊、网络等新闻媒体，应当免费播映、刊登预防接种公益宣传节目、栏目，
免费办理
-/
def check_e7c441122edf_32 : Rule := ⟨.free, "广播、电视、报刊、网络等新闻媒体，", "免费", "播映、刊登预防接种公益宣传节目、栏目"⟩
theorem rule_e7c441122edf_32 (e : Evidence) :
    review check_e7c441122edf_32 e = .complete ↔ fulfilled check_e7c441122edf_32 e :=
  complete_iff check_e7c441122edf_32 e
example : tests check_e7c441122edf_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第三十七条（节选）　村（居）民委员会应当及时了解流动人口中适龄儿童预防接种情况，
及时办理
-/
def check_e7c441122edf_37 : Rule := ⟨.time, "村（居）民委员会", "及时", "了解流动人口中适龄儿童预防接种情况"⟩
theorem rule_e7c441122edf_37 (e : Evidence) :
    review check_e7c441122edf_37 e = .complete ↔ fulfilled check_e7c441122edf_37 e :=
  complete_iff check_e7c441122edf_37 e
example : tests check_e7c441122edf_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
