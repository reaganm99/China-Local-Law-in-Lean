import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《内蒙古自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d0fe07a1
原文节选
第二条（节选）　本条例所称义务植树是指适龄公民为国土绿化无报酬的完成规定劳动量的植树任务，或者完成相应劳动量的育苗、管护和其他绿化任务。
地方用语在完整释义下的个案归类
-/
def check_8070c128766c_2 : Rule :=
  ⟨"义务植树", "适龄公民为国土绿化无报酬的完成规定劳动量的植树任务，或者完成相应劳动量的育苗、管护和其他绿化任务"⟩
theorem rule_8070c128766c_2 (e : Review) :
    assess check_8070c128766c_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8070c128766c_2.term = .yes ∧
      ((e.description check_8070c128766c_2.meaning = .yes ∧ e.usage check_8070c128766c_2.term = .no) ∨
       (e.description check_8070c128766c_2.meaning = .no ∧ e.usage check_8070c128766c_2.term = .yes)) :=
  conflict_iff check_8070c128766c_2 e
example : tests check_8070c128766c_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a9bd1a514b0
原文节选
第三条（节选）　本条例所称人工影响天气，是指为了避免或者减轻气象灾害，合理利用气候资源，在适当条件下通过科技手段对局部大气的物理、化学过程进行人工影响，实现增雨雪、防雹、消雨、消雾、防霜等目的的活动。
地方用语在完整释义下的个案归类
-/
def check_7472505594c4_3 : Rule :=
  ⟨"人工影响天气", "为了避免或者减轻气象灾害，合理利用气候资源，在适当条件下通过科技手段对局部大气的物理、化学过程进行人工影响，实现增雨雪、防雹、消雨、消雾、防霜等目的的活动"⟩
theorem rule_7472505594c4_3 (e : Review) :
    assess check_7472505594c4_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7472505594c4_3.term = .yes ∧
      ((e.description check_7472505594c4_3.meaning = .yes ∧ e.usage check_7472505594c4_3.term = .no) ∨
       (e.description check_7472505594c4_3.meaning = .no ∧ e.usage check_7472505594c4_3.term = .yes)) :=
  conflict_iff check_7472505594c4_3 e
example : tests check_7472505594c4_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文节选
第三条（节选）　本条例所称工资集体合同，是指职工方代表与企业方代表在工资集体协商基础上签订的有关职工劳动报酬等事项的书面协议。
地方用语在完整释义下的个案归类
-/
def check_4a1dbb6d9782_3 : Rule :=
  ⟨"工资集体合同", "职工方代表与企业方代表在工资集体协商基础上签订的有关职工劳动报酬等事项的书面协议"⟩
theorem rule_4a1dbb6d9782_3 (e : Review) :
    assess check_4a1dbb6d9782_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4a1dbb6d9782_3.term = .yes ∧
      ((e.description check_4a1dbb6d9782_3.meaning = .yes ∧ e.usage check_4a1dbb6d9782_3.term = .no) ∨
       (e.description check_4a1dbb6d9782_3.meaning = .no ∧ e.usage check_4a1dbb6d9782_3.term = .yes)) :=
  conflict_iff check_4a1dbb6d9782_3 e
example : tests check_4a1dbb6d9782_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文节选
第三条（节选）　本条例所称警务辅助人员（以下简称辅警），是指根据社会治安形势发展和公安工作实际需要，面向社会公开招聘，为公安机关日常运转和警务活动提供辅助支持的非人民警察身份人员，包括文职辅警和勤务辅警。
地方用语在完整释义下的个案归类
-/
def check_44d81e1be872_3 : Rule :=
  ⟨"警务辅助人员（以下简称辅警）", "根据社会治安形势发展和公安工作实际需要，面向社会公开招聘，为公安机关日常运转和警务活动提供辅助支持的非人民警察身份人员，包括文职辅警和勤务辅警"⟩
theorem rule_44d81e1be872_3 (e : Review) :
    assess check_44d81e1be872_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_44d81e1be872_3.term = .yes ∧
      ((e.description check_44d81e1be872_3.meaning = .yes ∧ e.usage check_44d81e1be872_3.term = .no) ∨
       (e.description check_44d81e1be872_3.meaning = .no ∧ e.usage check_44d81e1be872_3.term = .yes)) :=
  conflict_iff check_44d81e1be872_3 e
example : tests check_44d81e1be872_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区农村牧区饮用水供水条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f158c077119
原文节选
第三条（节选）　本条例所称农村牧区饮用水，是指自治区行政区域内苏木乡镇（不含旗县所在地城区）、嘎查村以及国有农牧林场的生活饮用水，不包括农业灌溉供水。
地方用语在完整释义下的个案归类
-/
def check_0448ab8b6778_3 : Rule :=
  ⟨"农村牧区饮用水", "自治区行政区域内苏木乡镇（不含旗县所在地城区）、嘎查村以及国有农牧林场的生活饮用水，不包括农业灌溉供水"⟩
theorem rule_0448ab8b6778_3 (e : Review) :
    assess check_0448ab8b6778_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0448ab8b6778_3.term = .yes ∧
      ((e.description check_0448ab8b6778_3.meaning = .yes ∧ e.usage check_0448ab8b6778_3.term = .no) ∨
       (e.description check_0448ab8b6778_3.meaning = .no ∧ e.usage check_0448ab8b6778_3.term = .yes)) :=
  conflict_iff check_0448ab8b6778_3 e
example : tests check_0448ab8b6778_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第二条（节选）　本条例所称特种设备是指涉及生命和财产安全、危险性较大的锅炉、压力容器(含气瓶，下同)、压力管道、电梯、起重机械、客运索道、大型游乐设施和场(厂)内专用机动车辆，以及国家法律、法规规定适用《中华人民共和国特种设备安全法》的其他特种设备。
地方用语在完整释义下的个案归类
-/
def check_9e1afc177b30_2 : Rule :=
  ⟨"特种设备", "涉及生命和财产安全、危险性较大的锅炉、压力容器(含气瓶，下同)、压力管道、电梯、起重机械、客运索道、大型游乐设施和场(厂)内专用机动车辆，以及国家法律、法规规定适用《中华人民共和国特种设备安全法》的其他特种设备"⟩
theorem rule_9e1afc177b30_2 (e : Review) :
    assess check_9e1afc177b30_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9e1afc177b30_2.term = .yes ∧
      ((e.description check_9e1afc177b30_2.meaning = .yes ∧ e.usage check_9e1afc177b30_2.term = .no) ∨
       (e.description check_9e1afc177b30_2.meaning = .no ∧ e.usage check_9e1afc177b30_2.term = .yes)) :=
  conflict_iff check_9e1afc177b30_2 e
example : tests check_9e1afc177b30_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a193585b307e
原文节选
第三条（节选）　本条例所称社会保障卡居民服务一卡通（以下简称一卡通），是指以社会保障卡为载体，集成身份识别、资金发放、支付结算等功能，实现持卡人凭社会保障卡跨地域、跨领域享受政务服务和公共服务，参与社会生活，实现一卡通用。
地方用语在完整释义下的个案归类
-/
def check_a74ae414596f_3 : Rule :=
  ⟨"社会保障卡居民服务一卡通（以下简称一卡通）", "以社会保障卡为载体，集成身份识别、资金发放、支付结算等功能，实现持卡人凭社会保障卡跨地域、跨领域享受政务服务和公共服务，参与社会生活，实现一卡通用"⟩
theorem rule_a74ae414596f_3 (e : Review) :
    assess check_a74ae414596f_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a74ae414596f_3.term = .yes ∧
      ((e.description check_a74ae414596f_3.meaning = .yes ∧ e.usage check_a74ae414596f_3.term = .no) ∨
       (e.description check_a74ae414596f_3.meaning = .no ∧ e.usage check_a74ae414596f_3.term = .yes)) :=
  conflict_iff check_a74ae414596f_3 e
example : tests check_a74ae414596f_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0cbed1fa7
原文节选
第二条（节选）　本条例所称见义勇为，是指公民在履行特定职责以外，为维护国家利益、社会公共利益或者他人人身、财产安全，不顾个人安危，同违法犯罪作斗争的行为。
地方用语在完整释义下的个案归类
-/
def check_3e34661575be_2 : Rule :=
  ⟨"见义勇为", "公民在履行特定职责以外，为维护国家利益、社会公共利益或者他人人身、财产安全，不顾个人安危，同违法犯罪作斗争的行为"⟩
theorem rule_3e34661575be_2 (e : Review) :
    assess check_3e34661575be_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3e34661575be_2.term = .yes ∧
      ((e.description check_3e34661575be_2.meaning = .yes ∧ e.usage check_3e34661575be_2.term = .no) ∨
       (e.description check_3e34661575be_2.meaning = .no ∧ e.usage check_3e34661575be_2.term = .yes)) :=
  conflict_iff check_3e34661575be_2 e
example : tests check_3e34661575be_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
