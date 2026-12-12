import Std

/- 《天津市人民代表大会常务委员会公示地方性法规案办法》
天津市人民代表大会常务委员会 · 索引公布日 2014-07-25
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7ed2c08cb
-/

namespace LocalLaw.«天津市».«天津市人民代表大会常务委员会公示地方性法规案办法»

/- 原文
第三条　对市人大常委会主任会议决定列入市人大常委会会议议程的地方性法规案，市人大常委会有关工作机构应当及时在天津市人大常委会门户网站上公示法规草案全文，公开征求社会意见。
对不宜提前公开的法规草案，市人大常委会主任会议可以决定暂缓公示。
-/

/- 第三条门户网站公示。已列入会议议程的法规案应当及时公示草案全文，主任会议决定暂缓公示时除外。 -/
def publishFullDraftPromptly (listed deferredByChairMeeting : Bool) : Bool :=
  listed && !deferredByChairMeeting

theorem listed_without_immediate_publication_has_deferral (deferred : Bool)
    (h : publishFullDraftPromptly true deferred = false) : deferred = true := by
  cases deferred <;> simp_all [publishFullDraftPromptly]

example : publishFullDraftPromptly true false = true := by decide
example : publishFullDraftPromptly true true = false := by decide

/- 原文
第四条　下列地方性法规案，经主任会议决定，还应当通过《天津日报》、《今晚报》、北方网等新闻媒体向社会公示法规草案，公开征求意见：
(一)涉及全市经济、社会发展重大问题的；
(二)对公民、法人或者其他组织权利义务有重大影响的；
(三)社会普遍关注的；
(四)其他需要广泛听取各方面意见的。
按照前款规定公示法规草案，由市人大常委会办公厅发布公告，公开征求意见时间一般为十天。
-/

/- 第四条第一款新闻媒体公示。主任会议决定且草案符合四类情形之一时，还应通过新闻媒体向社会公示。 -/
def publishViaNewsMedia
    (chairDecision citywideImportance majorRightsImpact broadConcern broadInputNeeded : Bool) : Bool :=
  chairDecision && (citywideImportance || majorRightsImpact || broadConcern || broadInputNeeded)

theorem public_concern_requires_chair_decision
    (chairDecision citywideImportance majorRightsImpact broadInputNeeded : Bool) :
    publishViaNewsMedia chairDecision citywideImportance majorRightsImpact true broadInputNeeded =
      chairDecision := by
  simp [publishViaNewsMedia]

example : publishViaNewsMedia true false true false false = true := by decide
example : publishViaNewsMedia false true true true true = false := by decide

end LocalLaw.«天津市».«天津市人民代表大会常务委员会公示地方性法规案办法»
