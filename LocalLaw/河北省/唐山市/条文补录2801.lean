import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
原文节选
第二十八条（节选）　文化广电和旅游主管部门应当推动陶瓷文化遗产的活化利用，
推动职责核对
-/
def check_138f7bc1137a_28 : Rule := ⟨"文化广电和旅游主管部门", .promotion, "推动", "陶瓷文化遗产的活化利用"⟩
theorem rule_138f7bc1137a_28 (e : Evidence) :
    review check_138f7bc1137a_28 e = .met ↔ fulfilled check_138f7bc1137a_28 e :=
  met_iff check_138f7bc1137a_28 e
example : tests check_138f7bc1137a_28 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文节选
第六条（节选）　社区居民委员会、住宅小区业主委员会和村民委员会（以下简称基层组织）以及物业服务人和犬业协会等组织，应当协助做好养犬管理和犬只免疫工作，
协助职责核对
-/
def check_95c68c1d4b17_6 : Rule := ⟨"社区居民委员会、住宅小区业主委员会和村民委员会（以下简称基层组织）以及物业服务人和犬业协会等组织，", .assistance, "协助", "做好养犬管理和犬只免疫工作"⟩
theorem rule_95c68c1d4b17_6 (e : Evidence) :
    review check_95c68c1d4b17_6 e = .met ↔ fulfilled check_95c68c1d4b17_6 e :=
  met_iff check_95c68c1d4b17_6 e
example : tests check_95c68c1d4b17_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第二十四条（节选）　各代表团审议法规草案时，提案人应当派人听取意见，
派员职责核对
-/
def check_f42f8f9dbd44_24 : Rule := ⟨"各代表团审议法规草案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_f42f8f9dbd44_24 (e : Evidence) :
    review check_f42f8f9dbd44_24 e = .met ↔ fulfilled check_f42f8f9dbd44_24 e :=
  met_iff check_f42f8f9dbd44_24 e
example : tests check_f42f8f9dbd44_24 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第三十五条（节选）　常委会会议审议法规议案时，应当邀请有关市人大代表列席会议，
邀请职责核对
-/
def check_f42f8f9dbd44_35 : Rule := ⟨"常委会会议审议法规议案时，", .procedure, "邀请", "有关市人大代表列席会议"⟩
theorem rule_f42f8f9dbd44_35 (e : Evidence) :
    review check_f42f8f9dbd44_35 e = .met ↔ fulfilled check_f42f8f9dbd44_35 e :=
  met_iff check_f42f8f9dbd44_35 e
example : tests check_f42f8f9dbd44_35 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第七条（节选）　市、有关县人民政府制定和实施城乡规划，应当加强对海岸线资源的保护、利用和管理，
加强工作力度核对
-/
def check_67ab0d795a1d_7 : Rule := ⟨"市、有关县人民政府制定和实施城乡规划，", .strengthen, "加强", "对海岸线资源的保护、利用和管理"⟩
theorem rule_67ab0d795a1d_7 (e : Evidence) :
    review check_67ab0d795a1d_7 e = .met ↔ fulfilled check_67ab0d795a1d_7 e :=
  met_iff check_67ab0d795a1d_7 e
example : tests check_67ab0d795a1d_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第十五条（节选）　县人民政府组织编制县域村镇体系规划，应当统筹城乡发展，
统筹职责核对
-/
def check_67ab0d795a1d_15 : Rule := ⟨"县人民政府组织编制县域村镇体系规划，", .coordination, "统筹", "城乡发展"⟩
theorem rule_67ab0d795a1d_15 (e : Evidence) :
    review check_67ab0d795a1d_15 e = .met ↔ fulfilled check_67ab0d795a1d_15 e :=
  met_iff check_67ab0d795a1d_15 e
example : tests check_67ab0d795a1d_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第十七条（节选）　新建、改建、扩建工程项目涉及城市供水工程的，用水建设方案应当征求城市供水主管部门、卫生健康行政主管部门和水行政主管部门意见。
征求职责核对
-/
def check_8f7c494d0a49_17 : Rule := ⟨"新建、改建、扩建工程项目涉及城市供水工程的，用水建设方案", .procedure, "征求", "城市供水主管部门、卫生健康行政主管部门和水行政主管部门意见"⟩
theorem rule_8f7c494d0a49_17 (e : Evidence) :
    review check_8f7c494d0a49_17 e = .met ↔ fulfilled check_8f7c494d0a49_17 e :=
  met_iff check_8f7c494d0a49_17 e
example : tests check_8f7c494d0a49_17 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文节选
第十条（节选）　市、县级人民政府自然资源和规划等有关部门在编制港口周边区域的相关规划时，应当征求市海洋口岸和港航行政管理部门的意见，
征求职责核对
-/
def check_931d96bd138a_10 : Rule := ⟨"市、县级人民政府自然资源和规划等有关部门在编制港口周边区域的相关规划时，", .procedure, "征求", "市海洋口岸和港航行政管理部门的意见"⟩
theorem rule_931d96bd138a_10 (e : Evidence) :
    review check_931d96bd138a_10 e = .met ↔ fulfilled check_931d96bd138a_10 e :=
  met_iff check_931d96bd138a_10 e
example : tests check_931d96bd138a_10 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文节选
第三十一条（节选）　港口设施所在地县、区人民政府（开发区管理委员会）应当加强对辖区内港口安全生产工作的领导，
加强工作力度核对
-/
def check_931d96bd138a_31 : Rule := ⟨"港口设施所在地县、区人民政府（开发区管理委员会）", .strengthen, "加强", "对辖区内港口安全生产工作的领导"⟩
theorem rule_931d96bd138a_31 (e : Evidence) :
    review check_931d96bd138a_31 e = .met ↔ fulfilled check_931d96bd138a_31 e :=
  met_iff check_931d96bd138a_31 e
example : tests check_931d96bd138a_31 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《唐山市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692378853070
原文节选
第二十二条（节选）　社区卫生服务中心（站）、村卫生室应当推进家庭医生签约服务，
推进职责核对
-/
def check_7a147b275d23_22 : Rule := ⟨"社区卫生服务中心（站）、村卫生室", .promotion, "推进", "家庭医生签约服务"⟩
theorem rule_7a147b275d23_22 (e : Evidence) :
    review check_7a147b275d23_22 e = .met ↔ fulfilled check_7a147b275d23_22 e :=
  met_iff check_7a147b275d23_22 e
example : tests check_7a147b275d23_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第四十条（节选）　公共信用信息提供主体应当加强对信用服务机构、行业协会、商会以及其他企事业单位市场信用工作的指导监督，
加强工作力度核对
-/
def check_a34b40b41280_40 : Rule := ⟨"公共信用信息提供主体", .strengthen, "加强", "对信用服务机构、行业协会、商会以及其他企事业单位市场信用工作的指导监督"⟩
theorem rule_a34b40b41280_40 (e : Evidence) :
    review check_a34b40b41280_40 e = .met ↔ fulfilled check_a34b40b41280_40 e :=
  met_iff check_a34b40b41280_40 e
example : tests check_a34b40b41280_40 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文节选
第三十八条（节选）　工资集体协商过程中因程序、内容等发生争议，双方不能协商解决的，人力资源社会保障行政部门应当会同工会、企业代表组织等有关方面人员共同协调处理。
会同职责核对
-/
def check_eebbfd0624f9_38 : Rule := ⟨"工资集体协商过程中因程序、内容等发生争议，双方不能协商解决的，人力资源社会保障行政部门", .coordination, "会同", "工会、企业代表组织等有关方面人员共同协调处理"⟩
theorem rule_eebbfd0624f9_38 (e : Evidence) :
    review check_eebbfd0624f9_38 e = .met ↔ fulfilled check_eebbfd0624f9_38 e :=
  met_iff check_eebbfd0624f9_38 e
example : tests check_eebbfd0624f9_38 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第四十三条（节选）　市、县级人民政府在应对自然灾害过程中，应当组织开展心理咨询、抚慰等心理危机干预和心理援助工作，
组织开展职责核对
-/
def check_bd806be771ec_43 : Rule := ⟨"市、县级人民政府在应对自然灾害过程中，", .combined, "组织开展", "心理咨询、抚慰等心理危机干预和心理援助工作"⟩
theorem rule_bd806be771ec_43 (e : Evidence) :
    review check_bd806be771ec_43 e = .met ↔ fulfilled check_bd806be771ec_43 e :=
  met_iff check_bd806be771ec_43 e
example : tests check_bd806be771ec_43 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第四十一条（节选）　预防未成年人犯罪工作协调机制的有关成员单位，应当加强协调联动，
加强工作力度核对
-/
def check_81ba530044de_41 : Rule := ⟨"预防未成年人犯罪工作协调机制的有关成员单位，", .strengthen, "加强", "协调联动"⟩
theorem rule_81ba530044de_41 (e : Evidence) :
    review check_81ba530044de_41 e = .met ↔ fulfilled check_81ba530044de_41 e :=
  met_iff check_81ba530044de_41 e
example : tests check_81ba530044de_41 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
